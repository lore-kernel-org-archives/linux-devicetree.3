Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710218;
	b=Azpkq/Io2SFHv9oG2DiGo0GB3xPH8bZ9fFtKnYtrxkDxvzUkH2XKUAo2krtJR3HijLxT
	 VNLbsxkJA/GJzemBylEWgQoSVeywMovHmpNZYWCIgqo8sMX2BS+IsvjoQWRxCk/q9Iulc
	 uwSBX1U5ZBIrpK3q/Ud4os29YwmVCtRwKy9cCLlKX4OvNuHQ+Lc3rJAm2dEPyKjkdd+8S
	 pUIWFSU6Jn8mYfpFf9bItM/8KUE0B/BPWiafrkHGnRNkGn6m8rc10CMyS+xUciaRlCZU2
	 A77QT9+W8d07QQv3yWTc9yM2wRQGh4dTq2VQsXK7D09v7rIktlMh8pAkz0E/6kFF8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1sFDjpypMASjDiKMVz6qjSo46+GqSVO3Eu3BpZwsAGQ=;
	b=cMFSj6njSyzYEPqyUnSR+7m4HxHoInDpOJy7Mlgrsmgl22BFHYYJJjLhikwiK18XLgvR
	 XdvSoaicySAfblc7E0t9Pz6vb/w/KENgsDTvTSDNqu3njE6BShpUpiJw9sbIC6S62b/hm
	 b0X8JCSBSVmnZd/z4JfCo3mS6DQ/9vZcSwohYCrIIbohpHv8/xdolcL2ulmFNgLgdQKJC
	 xNO9ss4xQF5K5CvaNpgEHcjBzv4yk3k3i4+IlMRyFxq99/YwDnYdqE1Fq7/MSp7Np+UmG
	 Mbo7oHgNNMe4DM9KEKGUJbjOTbht7bWXkCQrLHXLAey98hpdRumHiUX42ItlYTFIxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL8yHNLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BE8606A684;
	Thu, 31 Dec 2026 09:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL8yHNLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFBE41F000DA;
	Thu, 31 Dec 2026 09:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710218;
	bh=1sFDjpypMASjDiKMVz6qjSo46+GqSVO3Eu3BpZwsAGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aL8yHNLXUhj5oJqgpsJ3Cdw9WeZs9FPy/yK//3WEJqrRPezqvqA4fVKS0K+9w4Zv0
	 RTBFHj85j/CW8iYNyH5LcvvYOH6C8a+y5SbbPHh4Mt4rhlmLpWKFRy0tJWtUTVJxxy
	 0GkfZLTLeJ2MQACihJrZ1Z7wHBtIJ5+A95szQeCrv42K7ZL47diBcMw7H4paENB+lC
	 Z3J+bKAmgP07dYzcauJVaY/nb+Dlrqd40zQX4HL9vq6hq3IPnSAFwn3pr8bCDd/6Zc
	 P5T9hDJaN4p4GOMsoy9tXftxlnvpL4ee4KZ1GW1cJyG7Fol5u0fjReA5oxpImaUbXK
	 0m8kV0IlkhKGg==
Message-ID: <sashiko-outbox-293794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/10] iio: adc: qcom-vadc-common: add a parameter to
 qcom_adc_tm5_gen2_temp_res_scale()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-pmic5_gen4_adc-v3-4-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-4-e0a9dd66e52a@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 09:43:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: adc: qcom-vadc-common: commit message contradicts updated
  call sites
--

commit 2ec1cf22dc3209f684a87097f61254013134287d
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

iio: adc: qcom-vadc-common: add a parameter to qcom_adc_tm5_gen2_temp_res_s=
cale()

This commit adds a scal_code parameter to qcom_adc_tm5_gen2_temp_res_scale()
so callers can specify the full-scale code, and updates existing callers to
pass RATIO_MAX_ADC7.

> Add a scal_code parameter so that the caller can supply the right
> full-scale code for its ADC generation. Update the only existing
> call of this function in qcom-spmi-adc-tm5.c to pass RATIO_MAX_ADC7
> explicitly. With this patch, there is no behavior change.

[Severity: Low]
Should this sentence be updated to reflect all modified call sites?

The patch updates four calls across two drivers: two in
adc_tm5_gen2_configure() in drivers/thermal/qcom/qcom-spmi-adc-tm5.c and
two in adc_tm5_gen3_configure() in
drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pmic5_gen4=
_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com?part=3D4
