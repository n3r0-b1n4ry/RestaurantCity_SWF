package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2011")]
   public dynamic class MenuUiPopup extends MovieClip
   {
      
      public var mc_content:MenuUi;
      
      public function MenuUiPopup()
      {
         super();
         addFrameScript(11,frame12);
      }
      
      internal function frame12() : *
      {
         stop();
      }
   }
}

