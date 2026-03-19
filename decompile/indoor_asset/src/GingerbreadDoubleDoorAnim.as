package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1236")]
   public dynamic class GingerbreadDoubleDoorAnim extends MovieClip
   {
      
      public function GingerbreadDoubleDoorAnim()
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

