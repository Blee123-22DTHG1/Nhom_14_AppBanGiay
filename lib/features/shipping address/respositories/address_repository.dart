import 'package:doan_cuoiky_webgiay/features/shipping%20address/models/address.dart';

class AddressRepository {
  List<Address> getAddresses() {
    return const [
      Address(
        id: '1',
        label: 'nhà',
        fullAddress: '27/4/19/2 Nguyễn Văn Cự',
        city: 'TP HCM',
        state: 'Bình Tân',
        zipCode: '5000',
        isDefault: true,
        type: AddressType.home,
      ),
      Address(
        id: '2',
        label: 'Công sở',
        fullAddress: '324 Tòa High, Khu 200',
        city: 'Hà Nội',
        state: 'Hoàn Kiếm',
        zipCode: '5000',
        type: AddressType.office,
      ),
    ];
  }

  Address? getdefaultAddress() {
    return getAddresses().firstWhere(
      (address) => address.isDefault,
      orElse: () => getAddresses().first,
    );
  }
}
