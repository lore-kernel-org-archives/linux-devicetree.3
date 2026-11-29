Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940230;
	b=K84DEm3DCLQveV1qX6Awaz5HfZ+2jRkPnxTN6BUqgF1klzfrUYTIZ86EYsXBGUKnjMdl
	 bxRQbJdWFrRIfomqJ6Rk3WtUzXqWZj6eQ5AZeGz1sHTOZT9k+6eKHQ1iEB8xcwamSp4M3
	 30ZYVjSOeb2lUYPl/2bMlN7ubo6zYtjGAHOVHkFAos9yef41VrPfdMNs9/fNnSbNXe6yl
	 2PPiy031dsLAijgZQdi3rGNGwYXIjkQO7NrQ9CPH+MlJ5T0TriEUUKd344fWMldjYjU/P
	 f1l+Iyia070AqdRR8mSf1Ou9peIthtk3VqrAbim3S+QPz7dGodHTa+CgAJxzibmm6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cp5Klsl+D4If6Ta7k+wOEU8R7CL4cPu4X8Etpa7Dxt8=;
	b=WyrKAy9hMUedAcLNCCrJcv6nez4PkKLjbcsejQtHJK+QdIreXMPkfE/qUqt0LMnKEBOF
	 Li6hUZtVjpg1UGVJKuoPNAsWrh77XBi9eWgzg4ueTwZhzGZFbJd/QhtliXj1RTafIh/Vz
	 SGEzsn4kBFUwxtiyFWK1llcCzXq/IUzKVYjoq+gy4aobnyQKX+1CLym+r7LCLo35NKov+
	 4wMBdJGqT6FxosV1fBREleWAo/JMUvwxq9pdbMxJA4INWaJNIZDVMcSLhPAzVXYGvC4QN
	 N7ILef/3nT9pKfVYrV6tpUqs899lxd2il7TkL9hhNiG+/aa/WRlAl27Nurc1gv3At/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyvvUMc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5523E606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 08:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyvvUMc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6A51F00898;
	Sun, 29 Nov 2026 08:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795940229;
	bh=cp5Klsl+D4If6Ta7k+wOEU8R7CL4cPu4X8Etpa7Dxt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HyvvUMc+kTa645+y5Iji2bvgUUcoAiOzMFiGLTWGyxgFVsj0Zu41U3/w2j5naNsbp
	 hG3uGA6nTHyWIOxSFtdKIgmM4Pb72yX9vwaTR9e8eXVGEDpxxkGJawyNa8GeqjV8BE
	 it43oHORawj+sJqIF1SEfwNmCn5qFQUP3w7l5y3ZZsQbV336Icc4agxsN5kwjVRWoC
	 7RhZsBB4/bP2bHJodW+3vbECTmA3/NnIfQeasUb8423ne4xq+Zyrfgv+V47Vm7dLaC
	 23aySUllsZ2ON+MfVhD3KfA0r9Hq3JFbJ+QwSnWpdd0XHVCtFjj2gy7xHhSTSg35Rf
	 Ng2RtYdOEx9iA==
Message-ID: <sashiko-outbox-239414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pradeep P V K" <pradeep.pragallapati@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
References: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 08:17:08 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: mahua-qcb: duplicate UFS nodes and incomplete
  changelog
--

commit 5e5339542ff92f8c57bb2156899a1d7d174d4da6
Author: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>

arm64: dts: qcom: mahua-qcb: Enable UFS

This commit enables the UFS host controller and PHY on the mahua-qcb
board and wires the UFS PHY symbol clocks into the GCC node in
mahua.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-qcb.dts b/arch/arm64/boot/dts=
/qcom/mahua-qcb.dts
> index 16ad42466fbd7..3cff546cf3b17 100644
> --- a/arch/arm64/boot/dts/qcom/mahua-qcb.dts
> +++ b/arch/arm64/boot/dts/qcom/mahua-qcb.dts
> @@ -28,3 +28,21 @@ &tcsr {
>  	vdda-refgen3-0p9-supply =3D <&vreg_l1f1>;
>  	vdda-refgen3-1p2-supply =3D <&vreg_l4f1>;
>  };
> +
> +&ufs_mem_hc {
> +	reset-gpios =3D <&tlmm 250 GPIO_ACTIVE_LOW>;
> +
> +	vcc-supply =3D <&vreg_l17b0>;
> +	vcc-max-microamp =3D <1200000>;
> +	vccq-supply =3D <&vreg_l12b0>;
> +	vccq-max-microamp =3D <1200000>;
> +
> +	status =3D "okay";
> +};
> +
> +&ufs_mem_phy {
> +	vdda-phy-supply =3D <&vreg_l1c1>;
> +	vdda-pll-supply =3D <&vreg_l4f1>;
> +
> +	status =3D "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qc=
om/mahua.dtsi
> index e7141f8c9e0d3..9478a0b5f1783 100644
> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
> @@ -122,9 +122,9 @@ &gcc {
>  		 <0>,				/* QUSB4 1 PHY RX 1 */
>  		 <0>,				/* QUSB4 2 PHY RX 0 */
>  		 <0>,				/* QUSB4 2 PHY RX 1 */
> -		 <0>,				/* UFS PHY RX Symbol 0 */
> -		 <0>,				/* UFS PHY RX Symbol 1 */
> -		 <0>,				/* UFS PHY TX Symbol 0 */
> +		 <&ufs_mem_phy 0>,
> +		 <&ufs_mem_phy 1>,
> +		 <&ufs_mem_phy 2>,
>  		 <&usb_0_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
>  		 <&usb_1_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
>  		 <&usb_2_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,

[Severity: Low]
This isn't a bug, but the &ufs_mem_hc and &ufs_mem_phy nodes added to
mahua-qcb.dts are identical to those in glymur-qcb.dts. Since both boards
include glymur-qcb.dtsi after 71e1b237de83 ("arm64: dts: qcom: Commonize
glymur-qcb.dts to glymur-qcb.dtsi") and share on-SoC PHY supplies via
glymur-cob.dtsi after 6fdce1f4a17b ("arm64: dts: qcom: Consolidate Glymur
CoB power grid"), could the common QCB UFS nodes move to glymur-qcb.dtsi
(and the &ufs_mem_phy vdda-phy-supply and vdda-pll-supply properties to
glymur-cob.dtsi) instead of being duplicated?

Also, the commit subject and message only describe enabling UFS on
mahua-qcb, without mentioning the SoC-level GCC clock changes in
mahua.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-mahua-qcb-=
ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com?part=3D1
