package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1988")]
   public dynamic class RestaurantInstructionPanelPopup extends MovieClip
   {
      
      public var mc_content:RestaurantInstructionPanel;
      
      public function RestaurantInstructionPanelPopup()
      {
         super();
         addFrameScript(9,frame10);
      }
      
      internal function frame10() : *
      {
         stop();
      }
   }
}

