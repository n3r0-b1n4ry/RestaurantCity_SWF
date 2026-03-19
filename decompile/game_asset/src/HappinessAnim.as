package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1968")]
   public dynamic class HappinessAnim extends MovieClip
   {
      
      public var mc_happinessIcon:Happiness;
      
      public var tf_happiness:TextField;
      
      public function HappinessAnim()
      {
         super();
         addFrameScript(0,frame1,39,frame40);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame40() : *
      {
         gotoAndStop("idle");
      }
   }
}

