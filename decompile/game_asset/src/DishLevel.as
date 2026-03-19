package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1564")]
   public dynamic class DishLevel extends MovieClip
   {
      
      public var tf_level:TextField;
      
      public function DishLevel()
      {
         super();
         addFrameScript(0,frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

