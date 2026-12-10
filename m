Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919498;
	b=5NPYrVeJ5fxf+6HoKNiYobv6qVojekiiRt81TarC7wSuoxs0zUHBvqp7lA66pBDzCv6S
	 0jMteYE6E4gOyHXRO5F8M5dVN4fqzIkVCG3aKyNR/q6JTQZrYghbafgKZRS3y/5vI4ah0
	 TbfDcCJNUnG2jWZnZRXKnXfJqCJwoaCUCsb/07vCKR5scu3OspMSiQ4qedxqpyyerhUdm
	 k1zMEpJUhn6QEPcbvTRu9MnZGxdLN0rBoHxzV0RQ4qsEh2rlGgOJ9I4NE4GOx4n25muh3
	 c5yJxydZg2gwliKmunvKEkgGHNbUdp1Pdf7SSJ4PiFF0TBzq5PCnGE1kz/3ao6ANdmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mdl8wAGs9cqg1pwpAl3ZJ2LK3ZshpUt8JHKwJkJeaiA=;
	b=oaBZXshZCEvuvx+esqF6cTCFA4cnM++C27W1DxNp7sT0CEgn9ZqncKK7oF+dY38SNMae
	 GzCEa/ySL5PqvDtKGWWtKBucFbh4tSY4pZecSVCcKASSAwNJhRWAINO1bBGgqn82EyYn6
	 9MiRdJr7eePzd0iCK11TF+rMjDG7P6e9Y722LHRIYWnrG6gxYnFADqXa/wiPsjyIRD55L
	 etLHCyZEZzA7LbwHV/VDdp7PllwHR+ZsLfWaRHmG+zuelZxfM/6BstnwX9Svov0e2oE8i
	 Dk/Q/Syw1DkJbmJz0W9uH50hdUa2i3hyaidqBLkwy7fYTqv9tK27P4uZ4JGOWQUfEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5xHWC7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F174F606A336
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5xHWC7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A741E1F00936;
	Thu, 10 Dec 2026 16:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919497;
	bh=Mdl8wAGs9cqg1pwpAl3ZJ2LK3ZshpUt8JHKwJkJeaiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K5xHWC7TEARz8UMczwtqszVxXv5adh2Ygah1nIYAo1K6XcyVMtGq8zbSZDkD0zyEl
	 ZUhNSmb1EYa+7hQRc+RakaMgMoxZ7QuJRu4Lvx65qaNSZHDbiQSMlOc47BELWPgQS8
	 Bewqak2sPsVP5ExScMt5Q5CRtONCx5ZNUUTcvV3I53UFu4nL2h0yAxd3tz+EkpUET3
	 uVbY5sGT1Ws3eX6xwI9l87BAviXFRBSW8+fqSXrz6pkus/pvE/0Ocgh9Y7+1M8PW4X
	 rHVJeTg4Gfw9LRQDEcueY4x//LKhbs1UuwF6GBq0QxLsj1tDSRubksOWGC+85fXRMw
	 TRKJOcjTBRL8A==
Message-ID: <sashiko-outbox-261581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Enable USB 3.0 and HDMI ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-4-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
 <20261211-dragon-q6a-feat-fixes-v2-4-213d08b9c7df@radxa.com>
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
Date: Thu, 10 Dec 2026 16:18:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: swapped vdda-phy and vdda-pll supplies on
  usb_1_qmpphy
--

commit 1e612a3ee9bca30c54eda449d5dd93a74f0d604b
Author: Xilin Wu <sophon@radxa.com>

arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable USB 3.0 and HDMI ports

This commit enables the USB 3.0 controller, QMP combo PHY, DisplayPort
controller, HDMI bridge, and DP audio link on the Radxa Dragon Q6A board.

> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch=
/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
> index 6372b6a9538e7..cd5759d07ec54 100644
> --- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts

[ ... ]

> +&usb_1_qmpphy {
> +	vdda-phy-supply =3D <&vreg_l6b_1p2>;
> +	vdda-pll-supply =3D <&vreg_l1b_0p912>;

[Severity: Medium]
Are vdda-phy-supply and vdda-pll-supply swapped here?

On QCS6490 QMP PHYs (including the PCIe and UFS PHYs in this file and
sibling boards like qcs6490-rb3gen2.dts), vreg_l1b_0p912 supplies the
0.912V PHY core (vdda-phy-supply) and vreg_l6b_1p2 supplies the 1.2V PLL
(vdda-pll-supply).

In phy-qcom-qmp-combo.c, qmp_phy_vreg_l[] votes 21800 uA for vdda-phy and
36000 uA for vdda-pll against PM7325 pmic5_nldo's 30000 uA HPM threshold.

Swapping them leaves vreg_l6b_1p2 below HPM when other consumers are idle,
risking PLL instability or link failure, and reverses the regulator bulk
enable and disable order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dragon-q6a=
-feat-fixes-v2-0-213d08b9c7df@radxa.com?part=3D4
