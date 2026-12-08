Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726357;
	b=Q8aB8BBO219NF8kQSZP2he29xfb3bE5gF59Se5OluZiFXcmBhnQuqer0zrRZuKkYWhj1
	 qmSQIiZenho08R8mS/7tW1UDfHnuHCXupia2KxG70ucvsgEWgYOADoV4z3G9YkL1rvkAh
	 JNt7mJM3oMw7Vrfkm0dV2Qji6gP+R7ZfscyfZyjlWnJtQ3yUHqfPyojNqNwHPAu8uwhQi
	 ABR8qnlSz2NzIlHqPlcXe/vNiTQdqtuBWxIpfMUpybE3cwzUN7nfCsI1GP4q20VEAIYqX
	 AgowMrPZp+hWSnwWYWxIDt8YYQ6ROirCOCJD9f2QQ0J+KGHQENQPOxwSo+IGhJ/zzfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c1Vh/jvi2B2QjKQbPQBHKHYfcTrIXPlbt7n8w+y77/M=;
	b=rj2ZPDuKYwF4L53i61az5+J2bhdbMOSZntceiOW9m4cv/1Yl0ccVMSPj1pkzFJYL4O9e
	 dnzFqRdnRfTy9LSqP6TO90MMg1jWXOnvNkcMSh88q3fZsg37fFi7TfcYyUVWT9bH6fNI0
	 e6OmYq282OBBMHp0YmiMgtQKH6M3XzgALhNaqh4zYeRZ7r3L2c66RT3oxVJRz3w0Und6y
	 PycbJgWkoQxSlb4RqpGf2jc+lC+6rM9Kztpl2lWE4rUmoWD5IaTRRTeW/jqMS9a/diRtx
	 xMU17PS7eZMezPcUeiIvWT+eDhRTJbDa/u37rjm+WM4DP/R05CQiZubA2oqxY5Pp15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LKwEC/Eu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB30606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKwEC/Eu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D5C1F0092B;
	Tue,  8 Dec 2026 10:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726357;
	bh=c1Vh/jvi2B2QjKQbPQBHKHYfcTrIXPlbt7n8w+y77/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKwEC/Eu+B3QF7xDrv29drfENS9ChaswYse3cEAO3n3Frql1Gma7u4/Fc42UFnOo6
	 DtcTn8m+4Eq74CtVFFVFGxxEVWy4YRrC710cdBkVTq5Fe2cqkSXqxX/iUjGgMhKMEu
	 xPqYMrIT8vmX5LpOKwXoOq328qHOMT1UEh8F+dxdigdYTecxSJzRSQq/cyFiJjBXtK
	 Zy+tfrD7pNkzvsrKUjra+a/LEk9QIdLwR4ONuSltfXqxzvaoYf5AyKQUi8iXux6C71
	 FztxP1Wa1YN8DrANxhTltnCVJDLCpMwb3qNWfcrrfFXtCP6zYssBcSXVCnfB094gtq
	 v8NpgXCtLodnA==
Message-ID: <sashiko-outbox-256211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/10] arm64: dts: qcom: x1e80100: Add CCI
 definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:39:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: hamoa: identical no-op cci0_sleep and
  cci1_sleep states
--

commit 162ce07d65cb8b15eb35b9fb9abb2994cb91e0fe
Author: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

arm64: dts: qcom: x1e80100: Add CCI definitions

This commit adds the cci0 and cci1 Camera Control Interface bus nodes and
their default and sleep pinctrl states to hamoa.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 7d540e8394522..bccc5781a76a5 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi

[ ... ]

> @@ -6342,6 +6420,78 @@ tlmm: pinctrl@f100000 {
>  			gpio-ranges =3D <&tlmm 0 0 239>;
>  			wakeup-parent =3D <&pdc>;
> =20
> +			cci0_default: cci0-default-state {
> +				cci0_i2c0_default: cci0-i2c0-default-pins {
> +					/* cci_i2c_sda0, cci_i2c_scl0 */
> +					pins =3D "gpio101", "gpio102";
> +					function =3D "cci_i2c";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +
> +				cci0_i2c1_default: cci0-i2c1-default-pins {
> +					/* cci_i2c_sda1, cci_i2c_scl1 */
> +					pins =3D "gpio103", "gpio104";
> +					function =3D "cci_i2c";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +			};
> +
> +			cci0_sleep: cci0-sleep-state {
> +				cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
> +					/* cci_i2c_sda0, cci_i2c_scl0 */
> +					pins =3D "gpio101", "gpio102";
> +					function =3D "cci_i2c";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +
> +				cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
> +					/* cci_i2c_sda1, cci_i2c_scl1 */
> +					pins =3D "gpio103", "gpio104";
> +					function =3D "cci_i2c";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +			};
> +
> +			cci1_default: cci1-default-state {
> +				cci1_i2c0_default: cci1-i2c0-default-pins {
> +					/* cci_i2c_sda2, cci_i2c_scl2 */
> +					pins =3D "gpio105", "gpio106";
> +					function =3D "cci_i2c";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +
> +				cci1_i2c1_default: cci1-i2c1-default-pins {
> +					/* aon_cci_i2c_sda3, aon_cci_i2c_scl3 */
> +					pins =3D "gpio235", "gpio236";
> +					function =3D "aon_cci";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +			};
> +
> +			cci1_sleep: cci1-sleep-state {
> +				cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
> +					/* cci_i2c_sda2, cci_i2c_scl2 */
> +					pins =3D "gpio105", "gpio106";
> +					function =3D "cci_i2c";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +
> +				cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
> +					/* aon_cci_i2c_sda3, aon_cci_i2c_scl3 */
> +					pins =3D "gpio235", "gpio236";
> +					function =3D "aon_cci";
> +					drive-strength =3D <2>;
> +					bias-disable;
> +				};
> +			};

[Severity: Low]
Should cci0_sleep and cci1_sleep differ from cci0_default and cci1_default,
or be dropped?

Both sleep states duplicate their default counterparts verbatim, keeping
function set to cci_i2c and aon_cci with drive-strength =3D <2> and
bias-disable.  Selecting the sleep state is therefore a no-op and leaves the
pins muxed to the CCI block when CAM_CC_TITAN_TOP_GDSC powers off.

Either switch the sleep states to function =3D "gpio" (as kaanapali.dtsi do=
es
when using bias-disable) or remove cci0_sleep, cci1_sleep, and the pinctrl-1
references from cci0 and cci1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-hamoa_evk-=
v4-0-dd77cb623734@oss.qualcomm.com?part=3D1
