sub init()
    m.ageGate = m.top.findNode("ageGate")
    m.home = m.top.findNode("home")
    m.enterBtn = m.top.findNode("enterBtn")
    m.exitBtn = m.top.findNode("exitBtn")
    m.videoList = m.top.findNode("videoList")
    m.player = m.top.findNode("player")

    m.enterBtn.observeField("buttonSelected", "onEnter")
    m.exitBtn.observeField("buttonSelected", "onExit")
    m.videoList.observeField("itemSelected", "onVideoSelected")

    ' Placeholder catalog — replace with your feed/API response.
    ' streamFormat: "mp4", "hls", etc. url: direct stream URL you have rights to.
    m.videos = [
        { title: "Welcome to BoobTube (placeholder)", url: "", streamFormat: "mp4" }
        { title: "Your first upload goes here", url: "", streamFormat: "mp4" }
    ]

    m.enterBtn.setFocus(true)
end sub

sub onEnter()
    m.ageGate.visible = false
    m.home.visible = true
    content = CreateObject("roSGNode", "ContentNode")
    for each v in m.videos
        item = content.CreateChild("ContentNode")
        item.title = v.title
    end for
    m.videoList.content = content
    m.videoList.setFocus(true)
end sub

sub onExit()
    m.top.close = true
end sub

sub onVideoSelected()
    v = m.videos[m.videoList.itemSelected]
    if v = invalid or v.url = "" then return ' placeholder rows do nothing
    content = CreateObject("roSGNode", "ContentNode")
    content.url = v.url
    content.streamFormat = v.streamFormat
    content.title = v.title
    m.player.content = content
    m.player.visible = true
    m.player.control = "play"
    m.player.setFocus(true)
end sub
