package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1247")]
   public dynamic class DoubleSaloonDoorAnim extends MovieClip
   {
      
      public function DoubleSaloonDoorAnim()
      {
         super();
         addFrameScript(1,frame2,20,frame21);
      }
      
      internal function frame21() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

