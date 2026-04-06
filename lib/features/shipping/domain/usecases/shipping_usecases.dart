import 'package:icon_assessment/features/shipping/domain/repositories/shipping_repository.dart';



/// use case is a class responsible for encapsulating a specific piece of business logic or 
/// a particular operation that your application needs to perform.
/// It acts as a bridge between the presentation
/// layer and the data layer.
class ShippingUseCase {
	  
   final ShippingRepository shippingRepository;
   ShippingUseCase(this.shippingRepository);
}