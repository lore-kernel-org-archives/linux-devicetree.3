Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504196;
	b=iui8kGxC8AB/pE8U+deS5bu3zoZxpeUaVi2mPd4t2vw1yVRd1eUJibWYG21a68jqi4/Y
	 HyIshm9yfnOSoDEYbxtbhJ+9L6VyQkqmii4Uro/FxPhKHPNMfU5GkMJdaFmAAJhlk7RXS
	 UlUsS0akMYwGyr6SSiQIMGg5Iza9FZKoNUt71BdXUAMOOSQATixUMuRYvqFlr7Z7w4CaF
	 AK8vWUrMVPG9Q8dXHfScIDLp4/+JM/8kEdZT9AQ7uc6lqgQSkuBdYqNtkGjVrefSL9ELX
	 j7eXw1XklVQl4TSspUSvfHnbi/J9wZLpWprdRJ+1bDe6gZ70DnfwsCwkxQB+nWXme+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504196;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=pIYnT+Rh95z49q7bZCDZWgDBjR9sObOLAmaB8tzcCu0=;
	b=4Q64SvVwmlKKNznfrdH5lzb0qwdlSiQWPoVLjVwJP5jrJ8BW9miAoXLJQdAYyr2zLBgJ
	 QMUGX1dJXMeBX0j3qKkQ4BHdZRzR33GYX1BsBeQp+yxFpdLMxxy2kaqkTBXBJftwx47gB
	 GFFUBgtJ1TH1XWYIard5eJrGMVCpr5XpWJ28Uc4FljOVoTHspuwzwDOC8l3oCsvRpcHDz
	 JwaCI2nfJd63vPy8Xc86Ii8jVpkVEHkLBxk4vuZ31GsGrC9ncHg3k8uCKGHk73aWcpbjN
	 HJCDcBBh6sQkV/PZiuxYuipbPbgs6NkVEMgijxyvE6VSUCbFCl1ROU0jHHOnC7ECbbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOLhelw5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBDA606A31D;
	Thu, 17 Dec 2026 10:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOLhelw5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3F81F00936;
	Thu, 17 Dec 2026 10:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504195;
	bh=pIYnT+Rh95z49q7bZCDZWgDBjR9sObOLAmaB8tzcCu0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nOLhelw59Cc690htnADy542xeb7mGmdHO6Q2J1QeG+GUT95S+lhsN4pZteh4FP+K0
	 Ogmzu4dDupkfuRFwK9h6rnYgNc0ZFJABefK/z51ja+Gor/hXMnTohhgsSzCCGbf17g
	 XXoqHQdeaFEKyyFk1N0YM4aD5vMd2dSHZEJErPehKDTJ9jCT2qxiePjn+y0SGP3rM8
	 flpkQ/H+w2XSo3Os4cF2AzuRyZE9ZiSPXBnuvGTfaoOMkzZI4GIx/TykVtKvPzz4jC
	 bQ1vIYh08xEITa0LG+a12muNK9L2uWgFY1KVob5Dgs7BVV7Jq4TGaIXZUBAgC9pxqO
	 Fli5yrtKuw2Zg==
Date: Thu, 17 Dec 2026 11:43:08 +0100
From: Manivannan Sadhasivam <mani@kernel.org>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, nitin.rawat@oss.qualcomm.com
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
Message-ID: <ms5s5dsxhezo45ocukdzt35f3skll5vabujedgq4u2x5wt6465@pw65twmurhgu>
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
 <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
 <f187d525-b1bb-45b9-8e67-f698f193d93a@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f187d525-b1bb-45b9-8e67-f698f193d93a@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 04:33:16PM +0100, Konrad Dybcio wrote:
> On 12/3/26 2:55 PM, Pradeep Pragallapati wrote:
> > 
> > 
> > On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
> >> On 11/30/26 3:11 PM, Pradeep P V K wrote:
> >>> Mahua reuses the Glymur UFS configuration without any changes.
> >>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
> >>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
> >>> platforms. Also update the UFS PHY handle for the symbol clocks in
> >>> the GCC node.
> >>>
> >>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
> >>> ---
> >>
> >> [...]
> >>
> >>> +&ufs_mem_hc {
> >>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
> >>> +
> >>> +	vcc-supply = <&vreg_l17b0>;
> >>> +	vcc-max-microamp = <1200000>;
> >>> +	vccq-supply = <&vreg_l12b0>;
> >>> +	vccq-max-microamp = <1200000>;
> >>> +
> >>> +	status = "okay";
> >>> +};
> >>> +
> >>> +&ufs_mem_phy {
> >>> +	vdda-phy-supply = <&vreg_l1c1>;
> >>> +	vdda-pll-supply = <&vreg_l4f1>;
> >>
> >> Please move the supply assignments to glymur-cob.dtsi (I think the
> >> microamp values belong there too)
> > 
> > Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
> > Regarding the microamp values, are you referring to the host controller? If so, 
> > moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
> > supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?
> 
> Hmm, I'm a little torn on this. On one hand these regulators
> go out to an external (UFS) chip, but on the other hand they
> are the only ones that can be used for this purpose. I think
> it's fine if we just put it in glymur-cob then, worst case it
> remains disabled.
> 

That wouldn't be appropriate. glymur-cob.dtsi is used by production laptops that
don't have UFS and these regulators may not be there. I would suggest to keep
these supplies in the common board DTS.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
