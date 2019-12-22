--[[
README:

  helper to gererate samples files from wiki markdown

  V1.0 - 27.08.2019 - Olivier lutzwiller / sos.productions.com
]]

local lfs = require 'lfs'   

function flatten(s)
      s = string.gsub(s, '^%s+', '')
      s = string.gsub(s, '%s+$', '')
      s = string.gsub(s, '[\n\r]+', '§§')
   return s
end

function unflatten(s)
	s = string.gsub(s, '§§',"\n")
	return s
end

function tagcontents(str,sstart,ssend)
   local t = {}
   local function helper(line)
      table.insert(t, line)
      return ""
   end
    local from=1   
     while true do
     	
	     t1= string.find(str,sstart,from)
	     t2 = string.find(str,ssend,from+#sstart)
	     --print(t1, t2)

	     if(t1== nil) or (t2 == nil) then
	     	   break
	      end
	           
	      
	      content = string.sub(str,t1,t2-1)
	      --aegisub.debug.out("\n++"..content)
	      from=t2+#ssend+1
	     
	      helper(content)
	  end
      
   return t
end
    
	local samplefilename
	local sampledata=""
	
	function myprint(data)
			if(data:match("%.lua$")) then
				samplefilename=data
				local file = io.open(samplefilename, "w")
				file:write("")
				file:close()
			else
				local file = io.open(samplefilename, "a")
				sampledata=sampledata..data
				file:write(data)
				file:close()
			end
			
	end
	
	
	local function regexEscape(str)
		return str:gsub("[%(%)%.%%%+%-%*%?%[%^%$%]]", "%%%1")
	end
	
	
	
	function extractTextDelimited(content,sstart,ssend,from)
		t1= string.find(content,regexEscape(sstart),from)
		 if(t1== nil) then 
			from=0
		 else
			t2 = string.find(content,regexEscape(ssend),t1+#sstart)
			
	        extract = string.sub(content,t1+#sstart,t2-1)
		    --print("\n"..t1.."-"..t2..":"..extract)
		    from=t2+#ssend+1
		end
	    return from, extract
	end
	
	local scriptTotal=0
	
	function ExampleMDtoLUA(samples_dir,filename)
		
		local scriptNo=0
		local samplefilename=samples_dir..filename
		local file,error = io.open(samplefilename, "r")
		category= samplefilename:match("Examples%:[%-%s]([%w%-%s]-)%.md")
		if(category ~= nil) then
			scriptname=category..".lua" --filename:gsub("%.md",".lua")
			myprint(samples_dir..scriptname)
			local content = file:read("*all")
			file:close()
			content=flatten(content)
			local from=1 
			repeat
				sstart="**"
				ssend="**"
				from, title=extractTextDelimited(content,sstart,ssend,from)
				if(from ~=0) then
					sstart="```lua"
					ssend="```"
					from, code=extractTextDelimited(content,sstart,ssend,from)
					scriptfilename=scriptNo.."_"..title
					sampledata=""
					print(category,scriptfilename)
					myprint("\n--[[")
					myprint("\nREADME:")
					myprint("\n  Example "..scriptNo.." for category "..category) 
					myprint("\n"..title)
					myprint("\n]]\n")
					
					code=unflatten(code)
					myprint(code)
					
					lfs.mkdir(samples_dir..category)
					local file = io.open(samples_dir..category.."/"..scriptfilename..".lua", "w")
					file:write(sampledata)
					file:close()
					
					
					scriptNo=scriptNo+1
				end
			until(from == 0)
			print(category.. " has "..scriptNo.." sample scripts")
			scriptTotal=scriptTotal+scriptNo
		else
			--print("FILE '"..filename.. "' doesn't hold scripts, skipped")
			scriptNo=scriptNo-1
		end 
		
	end
	

   
-- Lua implementation of PHP scandir function
function scandir(directory)
    local i, t, popen = 0, {}, io.popen
    local pfile = popen('ls -a "'..directory..'"')
    for filename in pfile:lines() do
        i = i + 1
		--print(filename)
        t[i] = filename
    end
    pfile:close()
    return t
end
    
-- Guess ZeroBrane Studio installation directory
if(package.config:sub(1,1) == '/') then --Unixes  / Mac
	idePath="/opt/zbstudio/"
else --win
	idePath="C:/Program Files/zbstudio/"
end
samples_dir=idePath.."myprograms/luagui-samples/"

filenames=scandir(samples_dir)


print("Welcome on the MD to LUA sample converter V1.0 by sos-productions.com")
print("-----------------------------------------------------------------")
print("reading "..samples_dir.." expecting some markdown with lua scripts incorporated")
for i=3, #filenames do -- jump over . and ..
		
		filename=filenames[i] 
		if(filename:match("%.md$")) then
			ExampleMDtoLUA(samples_dir,filename)
		end
end

if(scriptTotal == 0) then
	print("None found é_è, get those from https://github.com/williamwilling/luagui.wiki.git")
	print("to get them, do 'git clone https://github.com/williamwilling/luagui.wiki.git' from "..idePath.."myprograms/, rename luagui.wiki to luagui-samples and relaunch this script")
else
	print("\nTOTAL SCRIPTS GENERATED "..scriptTotal.. " Enjoy!")
end