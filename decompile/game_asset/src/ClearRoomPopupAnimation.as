package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1556")]
   public dynamic class ClearRoomPopupAnimation extends MovieClip
   {
      
      public var mc_content:ClearRoomPopup;
      
      public function ClearRoomPopupAnimation()
      {
         super();
         addFrameScript(13,frame14);
      }
      
      internal function frame14() : *
      {
         stop();
      }
   }
}

