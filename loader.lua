local a=game:GetService"Players"
local b=game:GetService"HttpService"
local c=game:GetService"UserInputService"
local d=game:GetService"TweenService"

local e

local f
f={
Version="1.0.0",
Accent=Color3.fromRGB(224,40,40),
KeyFile="4ward/key.txt",
KeyFolder="4ward",
KeyLink="https://direct-link.net/11229707/ZMydFefOYObL",

Host="key-system-4ward.onrender.com",

Games={
{
Name="99 Seconds To Survive",
Callback=function()
local g=game:HttpGet("https://"..f.Host.."/scripts/99sts.lua")
local h,i=loadstring(g)
if not h then
error(i)
end
h()
end,
},
},
}

local g=(request)
or(http and http.request)
or http_request

local function formatExpires(h)
h=tonumber(h)
if not h then
return"-"
end
local i=os.date("%d.%m.%Y %H:%M",h)
local j=h-os.time()
if j<=0 then
return i
end
local k=math.floor(j/86400)
local l=math.floor((j%86400)/3600)
local m=math.floor((j%3600)/60)
local n
if k>0 then
n=k.."d "..l.."h"
elseif l>0 then
n=l.."h "..m.."m"
else
n=m.."m"
end
return i.." ("..n..")"
end

local function validateKey(h)
h=tostring(h):gsub("^%s+",""):gsub("%s+$","")
if not g then
return"error"
end

local i,j=pcall(g,{
Url="https://"..f.Host.."/check",
Method="POST",
Headers={["Content-Type"]="application/json"},
Body=b:JSONEncode{
key=h,
username=a.LocalPlayer.Name,
},
})
if not i or type(j)~="table"or type(j.Body)~="string"then
return"error"
end

local k,l=pcall(function()
return b:JSONDecode(j.Body)
end)
if not k or type(l)~="table"then
return"error"
end

if l.status=="valid"then
getfenv()["4ward-key"]=h
return"valid",{
Plan=l.plan or(l.paid and"Paid"or"Free"),
Expires=formatExpires(l.expires),
}
elseif l.status=="mismatch"then
return"mismatch"
elseif l.status=="invalid"then
return"invalid"
end
return"error"
end

local h=f.Accent

local i={
Window=Color3.fromRGB(14,14,14),
Surface=Color3.fromRGB(19,19,19),
Raised=Color3.fromRGB(28,28,28),
Stroke=Color3.fromRGB(34,34,34),
ControlStroke=Color3.fromRGB(38,38,38),
Text=Color3.fromRGB(244,244,244),
Muted=Color3.fromRGB(163,163,163),
Success=Color3.fromRGB(74,222,128),
Danger=Color3.fromRGB(255,92,80),
Disabled=Color3.fromRGB(90,90,90),
Control=Color3.fromRGB(26,26,26),
Input=Color3.fromRGB(12,12,12),
Track=Color3.fromRGB(42,42,42),
KnobOff=Color3.fromRGB(138,138,138),
Divider=Color3.fromRGB(30,30,30),
Scrollbar=Color3.fromRGB(51,51,51),
ButtonHover=Color3.fromRGB(33,33,33),
SuccessBg=Color3.fromRGB(15,36,24),
White=Color3.fromRGB(255,255,255),
}

local j={
Logo="rbxassetid://91278920994012",
Close="rbxassetid://10747384394",
Search="rbxassetid://10734943674",
Check="rbxassetid://10709790644",
}

local k={
Press=TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
Window=TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
Notify=TweenInfo.new(0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
Show=TweenInfo.new(0.45,Enum.EasingStyle.Back,Enum.EasingDirection.Out),
Hide=TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.In),
}

local l=36
local m,n=480,560

local function new(o,p,q)
local r=Instance.new(o)
local s
for t,u in pairs(p or{})do
if t=="Parent"then
s=u
else
r[t]=u
end
end
for t,u in ipairs(q or{})do
u.Parent=r
end
r.Parent=s
return r
end

local function corner(o)
return new("UICorner",{CornerRadius=UDim.new(0,o)})
end

local function stroke(o,p)
return new("UIStroke",{
Color=o,
Thickness=p or 1,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
})
end

local function list(o,p)
local q={Padding=UDim.new(0,o),SortOrder=Enum.SortOrder.LayoutOrder}
for r,s in pairs(p or{})do
q[r]=s
end
return new("UIListLayout",q)
end

local function padding(o,p,q,r)
return new("UIPadding",{
PaddingTop=UDim.new(0,o),
PaddingRight=UDim.new(0,p),
PaddingBottom=UDim.new(0,q),
PaddingLeft=UDim.new(0,r),
})
end

local function tween(o,p,q)
local r=d:Create(o,p,q)
r:Play()
return r
end

local function label(o)
local p={
BackgroundTransparency=1,
Font=Enum.Font.GothamMedium,
TextSize=13,
TextColor3=i.Text,
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
}
for q,r in pairs(o)do
p[q]=r
end
return new("TextLabel",p)
end

local function press(o)
o.AutoButtonColor=false
o.Text=o.Text or""
return o
end

local function onAccent(o)
local function lin(p)
return p<=0.04045 and p/12.92 or((p+0.055)/1.055)^2.4
end
local p=0.2126*lin(o.R)+0.7152*lin(o.G)+0.0722*lin(o.B)
return p>0.4 and Color3.fromRGB(14,14,14)or i.White
end

local function canHover()
return c:GetLastInputType()~=Enum.UserInputType.Touch
end

local function hover(o,p,q)
o.MouseEnter:Connect(function()
if canHover()then
p()
end
end)
o.MouseLeave:Connect(q)
end

local function isPress(o)
local p=o.UserInputType
return p==Enum.UserInputType.MouseButton1 or p==Enum.UserInputType.Touch
end

local function isMove(o)
local p=o.UserInputType
return p==Enum.UserInputType.MouseMovement or p==Enum.UserInputType.Touch
end

local function getParent()
local o,p=pcall(function()
return gethui and gethui()
end)
if o and p then
return p
end
return a.LocalPlayer:WaitForChild"PlayerGui"
end

local function readSavedKey()
local o,p=pcall(function()
if isfile and isfile(f.KeyFile)then
return readfile(f.KeyFile)
end
end)
if o and type(p)=="string"then
p=p:gsub("^%s+",""):gsub("%s+$","")
if p~=""then
return p
end
end
end

local function writeSavedKey(o)
pcall(function()
if isfolder and not isfolder(f.KeyFolder)then
makefolder(f.KeyFolder)
end
writefile(f.KeyFile,o)
end)
end

local function deleteSavedKey()
pcall(function()
if isfile and isfile(f.KeyFile)then
delfile(f.KeyFile)
end
end)
end

local o

local function getNotifyList()
if o and o.Parent then
return o
end
local p=new("ScreenGui",{
Name="4wardNotify",
ResetOnSpawn=false,
IgnoreGuiInset=true,
DisplayOrder=101,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
Parent=getParent(),
})
o=new("Frame",{
Name="List",
BackgroundTransparency=1,
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,-8,1,-8),
Size=UDim2.fromOffset(260,0),
AutomaticSize=Enum.AutomaticSize.Y,
Parent=p,
},{
list(8,{
HorizontalAlignment=Enum.HorizontalAlignment.Right,
VerticalAlignment=Enum.VerticalAlignment.Bottom,
}),
})
return o
end

e=function(p,q,r)
r=r or 4
local s=new("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromOffset(260,56),
Parent=getNotifyList(),
})
local t=new("CanvasGroup",{
Size=UDim2.fromScale(1,1),
Position=UDim2.new(1,24,0,0),
BackgroundColor3=i.Surface,
BorderSizePixel=0,
Parent=s,
},{corner(10)})
local u=new("Frame",{
Position=UDim2.fromScale(0,0),
Size=UDim2.fromScale(1,1),
BackgroundColor3=i.Surface:Lerp(h,0.2),
BorderSizePixel=0,
Parent=t,
})
new("ImageLabel",{
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,8,0.5,0),
Size=UDim2.fromOffset(36,36),
BackgroundTransparency=1,
Image=j.Logo,
ImageColor3=h,
ScaleType=Enum.ScaleType.Fit,
Parent=t,
})
label{
Position=UDim2.new(0,50,0,10),
Size=UDim2.new(1,-62,0,18),
Text=p or"Notification",
Font=Enum.Font.GothamBold,
TextSize=14,
Parent=t,
}
label{
Position=UDim2.new(0,50,0,28),
Size=UDim2.new(1,-62,0,14),
Text=q or"",
TextSize=12,
TextColor3=i.Muted,
Parent=t,
}
local v=press(new("TextButton",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
Text="",
ZIndex=5,
Parent=t,
}))
local w=false
local function close()
if w then
return
end
w=true
local x=tween(t,k.Notify,{Position=UDim2.new(1,24,0,0)})
x.Completed:Wait()
s:Destroy()
end
v.Activated:Connect(close)
tween(t,k.Notify,{Position=UDim2.new(0,0,0,0)})
tween(u,TweenInfo.new(r,Enum.EasingStyle.Linear),{Size=UDim2.fromScale(0,1)})
task.delay(r,close)
end

do
local p=getParent():FindFirstChild"4wardKey"
if p then
p:Destroy()
end
end

local p=new("ScreenGui",{
Name="4wardKey",
ResetOnSpawn=false,
IgnoreGuiInset=true,
DisplayOrder=100,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
Parent=getParent(),
})

local q=UDim2.fromScale(0.5,0.5)
local r=new("Frame",{
Name="Holder",
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=q,
Size=UDim2.fromOffset(m,236),
Parent=p,
})
local s=new("UIScale",{Parent=r})

local t=new("Frame",{
Name="Shadow",
Size=UDim2.fromScale(1,1),
BackgroundColor3=i.Window,
BorderSizePixel=0,
Parent=r,
},{corner(12)})
local u
do
local v,w=pcall(function()
local v=Instance.new"UIShadow"
v.Color=Color3.new(0,0,0)
v.Transparency=1
v.BlurRadius=UDim.new(0,24)
v.Offset=UDim2.fromOffset(0,8)
v.Parent=t
return v
end)
if v then
u=w
end
end

local v=new("CanvasGroup",{
Name="Window",
Size=UDim2.fromScale(1,1),
BackgroundColor3=i.Window,
BorderSizePixel=0,
Parent=r,
},{corner(12),stroke(i.ControlStroke)})

local w=new("Frame",{
Name="Topbar",
Size=UDim2.new(1,0,0,l),
BackgroundTransparency=1,
Visible=false,
ZIndex=10,
Parent=v,
},{
new("Frame",{
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,1),
BackgroundColor3=i.Raised,
BorderSizePixel=0,
}),
})
new("ImageLabel",{
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,6,0.5,0),
Size=UDim2.fromOffset(30,30),
BackgroundTransparency=1,
Image=j.Logo,
ImageColor3=h,
ScaleType=Enum.ScaleType.Fit,
Parent=w,
})

local function topButton(x,y)
local z=press(new("TextButton",{
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,y,0,0),
Size=UDim2.fromOffset(36,36),
BackgroundTransparency=1,
Text="",
Parent=w,
}))
local A=new("ImageLabel",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(16,16),
BackgroundTransparency=1,
Image=x,
ImageColor3=i.Muted,
ScaleType=Enum.ScaleType.Fit,
Parent=z,
})
hover(z,function()
tween(A,k.Press,{ImageColor3=h})
end,function()
tween(A,k.Press,{ImageColor3=i.Muted})
end)
return z
end
local x=topButton(j.Close,0)

do
local y,z
w.InputBegan:Connect(function(A)
if isPress(A)then
y,z=A.Position,r.Position
local B
B=A.Changed:Connect(function()
if A.UserInputState==Enum.UserInputState.End then
y=nil
B:Disconnect()
end
end)
end
end)
c.InputChanged:Connect(function(A)
if y and isMove(A)then
local B=A.Position-y
r.Position=UDim2.new(
z.X.Scale,z.X.Offset+B.X,
z.Y.Scale,z.Y.Offset+B.Y
)
end
end)
end

local y={}
local z={game=f.Games[1].Name,query="",attempts=0,cooldown=0}
local A
local B=0
local C={}
local D=true
local E=q
local F=false

local function loop(G,H,I)
local J=tween(G,H,I)
C[#C+1]=J
return J
end

local function setSize(G,H)
tween(r,k.Window,{Size=UDim2.fromOffset(G,H)})
end

local function begin(G,H,I)
w.Visible=G
setSize(H,I)
local J=G and l or 0
local K=new("CanvasGroup",{
Name="Screen",
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,J+4),
Size=UDim2.new(1,0,1,-J),
GroupTransparency=1,
Parent=v,
})
tween(K,k.Window,{GroupTransparency=0,Position=UDim2.fromOffset(0,J)})
A=K
return K
end

local function go(G,...)
if F then
return
end
B+=1
for H,I in ipairs(C)do
I:Cancel()
end
C={}
if A then
A:Destroy()
A=nil
end
y[G](...)
end

local function showWindow()
D=true
r.Visible=true
s.Scale=0.88
v.GroupTransparency=1
r.Position=UDim2.new(E.X.Scale,E.X.Offset,E.Y.Scale,E.Y.Offset+18)
tween(s,k.Show,{Scale=1})
tween(v,k.Window,{GroupTransparency=0})
tween(r,k.Show,{Position=E})
if u then
tween(u,k.Window,{Transparency=0.5})
end
end

local function destroyAll()
F=true
B+=1
for G,H in ipairs(C)do
H:Cancel()
end
p:Destroy()
end

x.Activated:Connect(destroyAll)

local function makeButton(G,H,I,J,K)
local L=press(new("TextButton",{
Position=J,
Size=K,
BackgroundColor3=i.Raised,
BorderSizePixel=0,
Font=Enum.Font.GothamBold,
TextSize=13,
Text=H,
TextColor3=i.Text,
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=G,
},{corner(6)}))
local M=stroke(i.ControlStroke)
M.Parent=L
local N={Instance=L,kind=I,enabled=true,hovered=false}
function N.refresh(O)
local P,Q,R
if not O.enabled then
P,Q,R=i.Control,i.Disabled,1
elseif O.kind=="primary"then
P=O.hovered and h:Lerp(i.White,0.12)or h
Q,R=onAccent(h),1
else
P=O.hovered and i.ButtonHover or i.Raised
Q,R=i.Text,0
end
M.Transparency=R
tween(L,k.Press,{BackgroundColor3=P,TextColor3=Q})
end
hover(L,function()
N.hovered=true
N:refresh()
end,function()
N.hovered=false
N:refresh()
end)
L.Activated:Connect(function()
if N.enabled and N.OnClick then
N.OnClick()
end
end)
N:refresh()
return N
end

local function makeField(G,H,I,J,K)
K=K or{}
local L={error=false,focused=false}
L.Frame=new("Frame",{
Position=H,
Size=I,
BackgroundColor3=i.Input,
BorderSizePixel=0,
Parent=G,
},{corner(6)})
L.Stroke=stroke(i.ControlStroke)
L.Stroke.Parent=L.Frame
local M=K.icon and 34 or 12
if K.icon then
L.Icon=new("ImageLabel",{
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,12,0.5,0),
Size=UDim2.fromOffset(14,14),
BackgroundTransparency=1,
Image=K.icon,
ImageColor3=i.Muted,
ScaleType=Enum.ScaleType.Fit,
Parent=L.Frame,
})
end
local N=K.rightPad or 12
L.Box=new("TextBox",{
Position=UDim2.fromOffset(M,0),
Size=UDim2.new(1,-(M+N),1,0),
BackgroundTransparency=1,
Font=K.font or Enum.Font.Code,
TextSize=K.textSize or 12,
TextColor3=i.Text,
PlaceholderText=J,
PlaceholderColor3=i.KnobOff,
Text="",
TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,
Parent=L.Frame,
})
function L.refresh(O)
local P=O.error and i.Danger or(O.focused and h or i.ControlStroke)
O.Stroke.Color=P
if O.Icon then
tween(O.Icon,k.Press,{ImageColor3=O.focused and h or i.Muted})
end
end
L.Box.Focused:Connect(function()
L.focused=true
L:refresh()
end)
L.Box.FocusLost:Connect(function()
L.focused=false
L:refresh()
end)
return L
end

local G=setmetatable({},{__mode="k"})

local function shake(H)
local I=G[H]
if not I then
I={base=H.Position,id=0}
G[H]=I
end

I.id+=1
local J=I.id
if I.tween then
I.tween:Cancel()
I.tween=nil
end

local K=I.base
H.Position=K

task.spawn(function()
for L,M in ipairs{-4,4,-2,0}do
if I.id~=J or not H.Parent then
return
end
local N=tween(H,TweenInfo.new(0.075,Enum.EasingStyle.Quad),{
Position=UDim2.new(K.X.Scale,K.X.Offset+M,K.Y.Scale,K.Y.Offset),
})
I.tween=N
N.Completed:Wait()
end
if I.id==J then
I.tween=nil
H.Position=K
end
end)
end

local function spinner(H,I)
local J=new("Frame",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,I,0.5,0),
Size=UDim2.fromOffset(12,12),
BackgroundTransparency=1,
Parent=H,
},{corner(6)})
local K=stroke(i.White,2)
K.Parent=J
local L=new("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(0.25,0),
NumberSequenceKeypoint.new(0.2501,0.65),
NumberSequenceKeypoint.new(1,0.65),
},
})
L.Parent=K
loop(L,TweenInfo.new(0.7,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})
end

local function indeterminateBar(H)
local I=new("Frame",{
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,3),
BackgroundTransparency=1,
ClipsDescendants=true,
Parent=H,
})
local J=new("Frame",{
Position=UDim2.fromScale(-0.35,0),
Size=UDim2.fromScale(0.35,1),
BackgroundColor3=h,
BorderSizePixel=0,
Parent=I,
})
loop(J,TweenInfo.new(1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{
Position=UDim2.fromScale(1,0),
})
end

local function progressBar(H,I,J)
local K=new("Frame",{
AnchorPoint=Vector2.new(0.5,0),
Position=I,
Size=UDim2.fromOffset(220,4),
BackgroundColor3=i.Track,
BorderSizePixel=0,
ClipsDescendants=true,
Parent=H,
},{corner(2)})
local L=new("Frame",{
Size=UDim2.fromScale(0,1),
BackgroundColor3=h,
BorderSizePixel=0,
Parent=K,
})
loop(L,TweenInfo.new(J,Enum.EasingStyle.Cubic,Enum.EasingDirection.InOut),{
Size=UDim2.fromScale(1,1),
})
end

local function centerLogo(H,I,J)
local K=new("ImageLabel",{
AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,I),
Size=UDim2.fromOffset(J,J),
BackgroundTransparency=1,
Image=j.Logo,
ImageColor3=h,
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Fit,
Parent=H,
})
loop(K,TweenInfo.new(1.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{
ImageTransparency=0,
})
end

y.loading=function()
local H=begin(false,m,236)
local I=B
centerLogo(H,67,64)
progressBar(H,UDim2.new(0.5,0,0,141),2.4)
local J=label{
AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,155),
Size=UDim2.fromOffset(220,14),
Text="Starting",
Font=Enum.Font.Code,
TextSize=11,
TextColor3=i.Muted,
TextXAlignment=Enum.TextXAlignment.Center,
Parent=H,
}
task.delay(1.2,function()
if B==I then
J.Text="Loading key system"
end
end)

task.delay(2.4,function()
if B~=I then
return
end
local K=readSavedKey()
if K then
local L,M=validateKey(K)
if B~=I then
return
end
if L=="valid"then
go("success",M)
return
end
if L=="error"then
go("form",{err="network",key=K})
return
end
deleteSavedKey()
go("form",L=="mismatch"and{err="mismatch"}or nil)
return
end
go"form"
end)
end

local H={
invalid="Invalid key. Check for typos and try again.",
cooldown="Too many attempts. Wait a few seconds.",
mismatch="This key is linked to another Roblox account.",
network="Can't reach the server. Try again in a moment.",
}

y.form=function(I)
I=I or{}
local J,K=I.verifying,I.err
local L=K and 142 or 118
local M=begin(true,m,l+L+34+22)
local N=B

label{
Position=UDim2.fromOffset(22,18),
Size=UDim2.new(1,-44,0,24),
Text="Enter your key",
Font=Enum.Font.GothamBold,
TextSize=18,
Parent=M,
}
label{
Position=UDim2.fromOffset(22,42),
Size=UDim2.new(1,-44,0,18),
Text="Get a key from the link, then enter it here.",
TextSize=12,
TextColor3=i.Muted,
Parent=M,
}

local O=makeField(M,UDim2.fromOffset(22,74),UDim2.new(1,-44,0,36),"Key")
O.Box.Text=I.key or""
if J then
O.Box.TextEditable=false
O.Box.TextColor3=i.Muted
end

local P
if K then
P=new("Frame",{
Position=UDim2.fromOffset(22,118),
Size=UDim2.new(1,-44,0,16),
BackgroundTransparency=1,
Parent=M,
})
local Q=new("Frame",{
Position=UDim2.fromOffset(0,2),
Size=UDim2.fromOffset(12,12),
BackgroundTransparency=1,
Parent=P,
},{corner(6)})
stroke(i.Danger,1.5).Parent=Q
label{
Size=UDim2.fromScale(1,1),
Text="!",
Font=Enum.Font.GothamBold,
TextSize=9,
TextColor3=i.Danger,
TextXAlignment=Enum.TextXAlignment.Center,
Parent=Q,
}
label{
Position=UDim2.fromOffset(18,0),
Size=UDim2.new(1,-18,1,0),
Text=H[K]or H.invalid,
TextSize=12,
TextColor3=i.Danger,
Parent=P,
}
O.error=true
O:refresh()
shake(O.Frame)
end

local Q=makeButton(M,J and"Verifying…"or"Verify key","primary",
UDim2.fromOffset(22,L),UDim2.new(1,-136,0,34))
local R=makeButton(M,"Get key","secondary",
UDim2.new(1,-22,0,L),UDim2.fromOffset(84,34))
R.Instance.AnchorPoint=Vector2.new(1,0)

if P then
O.Box:GetPropertyChangedSignal"Text":Connect(function()
if P.Visible then
P.Visible=false
O.error=false
O:refresh()
Q.Instance.Position=UDim2.fromOffset(22,118)
R.Instance.Position=UDim2.new(1,-22,0,118)
setSize(m,l+118+34+22)
end
end)
end

if J then
Q.enabled,R.enabled=false,false
Q:refresh()
R:refresh()
spinner(Q.Instance,-50)
indeterminateBar(M)
task.spawn(function()
task.wait(0.6)
if B~=N then
return
end
local S,T=validateKey(I.key)
if B~=N then
return
end
if S=="error"then
go("form",{err="network",key=I.key})
elseif S=="valid"then
writeSavedKey(I.key)
z.attempts=0
go("success",T)
else
z.attempts+=1
if z.attempts>=5 then
z.cooldown=os.clock()+30
z.attempts=0
end
go("form",{err=S,key=I.key})
end
end)
return
end

local function submit()
if not Q.enabled then
return
end
local S=O.Box.Text:gsub("^%s+",""):gsub("%s+$","")
if S==""then
shake(O.Frame)
return
end
go("form",{verifying=true,key=S})
end
Q.OnClick=submit
R.OnClick=function()
go("getkey",O.Box.Text)
end
O.Box.FocusLost:Connect(function(S)
if S then
submit()
end
end)

if z.cooldown>os.clock()then
Q.enabled=false
Q:refresh()
task.spawn(function()
while B==N do
local S=math.ceil(z.cooldown-os.clock())
if S<=0 then
break
end
Q.Instance.Text="Wait "..S.."s"
task.wait(0.25)
end
if B==N then
Q.Instance.Text="Verify key"
Q.enabled=true
Q:refresh()
end
end)
end
end

y.getkey=function(I)
local J=l+18+42+14+64+14+36+14+34+22
local K=begin(true,m,J)
local L=B

label{
Position=UDim2.fromOffset(22,18),
Size=UDim2.new(1,-44,0,24),
Text="Get your key",
Font=Enum.Font.GothamBold,
TextSize=18,
Parent=K,
}
label{
Position=UDim2.fromOffset(22,42),
Size=UDim2.new(1,-44,0,18),
Text="It takes about a minute.",
TextSize=12,
TextColor3=i.Muted,
Parent=K,
}

local M={"Copy the link below","Open it and finish the checkpoint","Copy the key and enter it here"}
for N,O in ipairs(M)do
local P=74+(N-1)*24
local Q=new("Frame",{
Position=UDim2.fromOffset(22,P),
Size=UDim2.fromOffset(18,18),
BackgroundColor3=i.Raised,
BorderSizePixel=0,
Parent=K,
},{corner(9)})
label{
Size=UDim2.fromScale(1,1),
Text=tostring(N),
Font=Enum.Font.Code,
TextSize=10,
TextXAlignment=Enum.TextXAlignment.Center,
Parent=Q,
}
label{
Position=UDim2.fromOffset(50,P),
Size=UDim2.new(1,-72,0,18),
Text=O,
TextSize=12,
Parent=K,
}
end

local N=makeField(K,UDim2.fromOffset(22,152),UDim2.new(1,-44,0,36),"",{rightPad=70})
N.Box.Text=f.KeyLink
N.Box.TextEditable=false
local O=press(new("TextButton",{
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-5,0.5,0),
Size=UDim2.fromOffset(56,26),
BackgroundColor3=i.Raised,
BorderSizePixel=0,
Font=Enum.Font.GothamBold,
TextSize=11,
Text="Copy",
TextColor3=i.Muted,
Parent=N.Frame,
},{corner(4)}))
O.Activated:Connect(function()
pcall(function()
setclipboard(f.KeyLink)
end)
O.Text="Copied"
O.TextColor3=i.Success
task.delay(1.5,function()
if B==L then
O.Text="Copy"
O.TextColor3=i.Muted
end
end)
end)

local P=makeButton(K,"Back","secondary",UDim2.fromOffset(22,202),UDim2.fromOffset(70,34))
P.OnClick=function()
go("form",{key=I})
end
end

y.success=function(I)
I=I or{}
local J=begin(true,m,l+278)

local K=m-44

local L=new("Frame",{
AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,22),
Size=UDim2.fromOffset(44,44),
BackgroundColor3=i.SuccessBg,
BorderSizePixel=0,
Parent=J,
},{corner(22)})
new("ImageLabel",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(22,22),
BackgroundTransparency=1,
Image=j.Check,
ImageColor3=i.Success,
ScaleType=Enum.ScaleType.Fit,
Parent=L,
})
label{
Position=UDim2.fromOffset(22,76),
Size=UDim2.fromOffset(K,24),
Text="Key verified",
Font=Enum.Font.GothamBold,
TextSize=18,
TextXAlignment=Enum.TextXAlignment.Center,
Parent=J,
}

local M=new("Frame",{
Position=UDim2.fromOffset(22,110),
Size=UDim2.fromOffset(K,60),
BackgroundColor3=i.Surface,
BorderSizePixel=0,
Parent=J,
},{corner(8),stroke(i.Stroke)})
local N={{"Plan",I.Plan or"-"},{"Expires",I.Expires or"-"}}
for O,P in ipairs(N)do
local Q=(O-1)*30
label{
Position=UDim2.fromOffset(12,Q),
Size=UDim2.new(0.5,-12,0,30),
Text=P[1],
TextSize=12,
Parent=M,
}
label{
Position=UDim2.new(0.5,0,0,Q),
Size=UDim2.new(0.5,-12,0,30),
Text=P[2],
Font=Enum.Font.Code,
TextSize=12,
TextColor3=i.Muted,
TextXAlignment=Enum.TextXAlignment.Right,
Parent=M,
}
if O>1 then
new("Frame",{
Position=UDim2.fromOffset(0,Q),
Size=UDim2.new(1,0,0,1),
BackgroundColor3=i.Divider,
BorderSizePixel=0,
Parent=M,
})
end
end

local O=makeButton(J,"Continue","primary",UDim2.fromOffset(22,180),UDim2.fromOffset(K,34))
O.OnClick=function()
go"loader"
end

local P=makeButton(J,"Use another key","secondary",UDim2.fromOffset(22,222),UDim2.fromOffset(K,34))
P.OnClick=function()
deleteSavedKey()
pcall(function()
getfenv()["4ward-key"]=nil
end)
z.attempts=0
go"form"
end
end

y.loader=function()
local I=begin(true,n,l+338)
local J=n-44

local K=makeField(I,UDim2.fromOffset(22,18),UDim2.fromOffset(J,36),"Search games…",{
icon=j.Search,
font=Enum.Font.GothamMedium,
textSize=13,
})
K.Box.Text=z.query

local L=new("Frame",{
Position=UDim2.fromOffset(22,64),
Size=UDim2.fromOffset(J,208),
BackgroundColor3=i.Surface,
BorderSizePixel=0,
ClipsDescendants=true,
Parent=I,
},{corner(8),stroke(i.Stroke)})
label{
Position=UDim2.fromOffset(10,0),
Size=UDim2.new(1,-60,0,32),
Text="Games",
Font=Enum.Font.GothamBold,
TextSize=12,
Parent=L,
}
local M=label{
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-10,0,0),
Size=UDim2.fromOffset(40,32),
Text="",
Font=Enum.Font.Code,
TextSize=11,
TextColor3=i.KnobOff,
TextXAlignment=Enum.TextXAlignment.Right,
Parent=L,
}
new("Frame",{
Position=UDim2.fromOffset(0,32),
Size=UDim2.new(1,0,0,1),
BackgroundColor3=i.Divider,
BorderSizePixel=0,
Parent=L,
})
local N=new("ScrollingFrame",{
Position=UDim2.fromOffset(0,33),
Size=UDim2.new(1,0,1,-33),
BackgroundTransparency=1,
BorderSizePixel=0,
ScrollBarThickness=3,
ScrollBarImageColor3=i.Scrollbar,
CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
Parent=L,
},{padding(4,4,4,4),list(2)})

local O=makeButton(I,"Load "..z.game,"primary",UDim2.fromOffset(22,282),UDim2.fromOffset(J,34))

local function render()
for P,Q in ipairs(N:GetChildren())do
if Q:IsA"TextButton"or Q:IsA"TextLabel"then
Q:Destroy()
end
end
local P=string.lower(z.query:gsub("^%s+",""):gsub("%s+$",""))
local Q=0
for R,S in ipairs(f.Games)do
if P==""or string.find(string.lower(S.Name),P,1,true)then
Q+=1
local T=S.Name==z.game
local U=press(new("TextButton",{
LayoutOrder=R,
Size=UDim2.new(1,0,0,32),
BackgroundColor3=T and i.Raised or i.Control,
BackgroundTransparency=T and 0 or 1,
BorderSizePixel=0,
Font=Enum.Font.GothamMedium,
TextSize=13,
Text=S.Name,
TextColor3=T and i.Text or i.Muted,
TextXAlignment=Enum.TextXAlignment.Left,
Parent=N,
},{corner(6),padding(0,10,0,10)}))
if T then
new("Frame",{
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,-10,0.5,0),
Size=UDim2.fromOffset(2,16),
BackgroundColor3=h,
BorderSizePixel=0,
Parent=U,
},{corner(1)})
else
hover(U,function()
tween(U,k.Press,{BackgroundTransparency=0})
end,function()
tween(U,k.Press,{BackgroundTransparency=1})
end)
end
U.Activated:Connect(function()
z.game=S.Name
O.Instance.Text="Load "..S.Name
render()
end)
end
end
M.Text=tostring(Q)
if Q==0 then
label{
Size=UDim2.new(1,0,0,32),
Text="  No games found. Try another name.",
TextSize=12,
TextColor3=i.Muted,
Parent=N,
}
end
end
render()

K.Box:GetPropertyChangedSignal"Text":Connect(function()
z.query=K.Box.Text
render()
end)
O.OnClick=function()
for P,Q in ipairs(f.Games)do
if Q.Name==z.game then
go("handoff",Q)
return
end
end
end
end

y.handoff=function(I)
local J=begin(false,m,236)
local K=B
centerLogo(J,77,48)
progressBar(J,UDim2.new(0.5,0,0,141),1.6)
label{
AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,155),
Size=UDim2.fromOffset(300,14),
Text="Loading "..I.Name,
Font=Enum.Font.Code,
TextSize=11,
TextColor3=i.Muted,
TextXAlignment=Enum.TextXAlignment.Center,
Parent=J,
}
task.delay(1.8,function()
if B~=K then
return
end
F=true
local L=tween(s,k.Hide,{Scale=0.94})
tween(v,k.Hide,{GroupTransparency=1})
if u then
tween(u,k.Hide,{Transparency=1})
end
L.Completed:Wait()
p:Destroy()
task.spawn(function()
local M,N=pcall(I.Callback)
if not M then
warn("[4ward] "..tostring(N))
end
end)
end)
end

showWindow()
go"loading"
