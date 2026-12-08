Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741874;
	b=w7dMaTD2q3JdpJNz9rshSMXZszeueo2xKrKzvAymSqQ3h+b53naojl9iq44zoQOzYMRt
	 wzCiM9dgvUMTw/m5FyoAc8/Mb87dzYED71NwVR0i3K7bCAkIwH3cJqu3NKEUNkUmmXfwB
	 bUJM0eH3Eazamr7r7rj8BqF1Fi/eQdCuKdv2OsOPZ5N9rTBrEEakLTYRG4hDEW4lhJGQS
	 KudcaTnueOmMFRywAzGY7B/1AZQ2YO+gt4Z3Np6EYgQX3OrASvABysDecTrRbJ3xsmQa4
	 njhclAyZQ9yhG/thWbAd6by/zph0yi/mT+GnWd3ub/VGLGwrA+fYwK5fWGflYI8AsoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741874;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XP2kqV2jjun3Wj/21HO31eqWPJaJAz5R7Qvdw4dCTC8=;
	b=dSDUIMKbszqp+aWJZAW/0u8gceIWnDDKgHUtf4jjtgB0XBV6C26Zyl+z25gvApQmORLv
	 oXu9t3kiHG3FH4y43DmFgzR6H8acHX5Oounrl393UMrOWR4KvZ9Voo6pLCnMeawdoN9/O
	 cGOI0Bh1ohvGiD+ZCgEnXDtnqkxDn9Miyq4HCvNCQ1V5YmpAxFyKjahJdfrV3hfoidFnS
	 1hW5fe7bzdJo+ckoh7yGcvaIoJO8uOCRN96Os9z/LPAf+dBa3XiDgkORCcnMfOgXhyRBc
	 53gzGKktwfrJ1omxBsCTXTDqv7YLL7RgoUtTRI7YNNxJVwiiRyezl9FXbmzE8CgzP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8fGSFj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A2B60A2610;
	Tue,  8 Dec 2026 14:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8fGSFj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BEC71F00A04;
	Tue,  8 Dec 2026 14:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741873;
	bh=XP2kqV2jjun3Wj/21HO31eqWPJaJAz5R7Qvdw4dCTC8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V8fGSFj9k8C5aMUW5ag3/YttcgF4WP4KKE2VG/knDFgn3EdnQOaw6ueHJc2fMmC95
	 1YSeK9BTl6EvZYMSUJCjVtO7SaGeroSceSCtlQ5n14750YXLBWKBLjgicEd9gZNXHf
	 +FIWpVHBN/AZj37RZvgifaxu1YksU8Ce7gsUjGLwMXfLHnsk1z5dVQUFbzrjXRdWBR
	 X+Mia1y2N1RruJI8yG03thcRaXwAAwrutE57k4gzsMHVKqQHLeMmyH4ukbTsdf16F9
	 zypEcCfXSAnz9U1mELNmy3ATaPdzbt+stQTg7EXqWT+55MbOExNknuNUNk23+r14Lp
	 0tGtKYIGoOAJg==
Message-ID: <375d7068-7ef8-42d2-8c6f-2893ecce143f@kernel.org>
Date: Tue, 8 Dec 2026 16:57:44 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/10] drm/panel: novatek-nt36672e: Add SM8450 HDK
 display card
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ritesh Kumar <quic_riteshk@quicinc.com>, dri-devel@lists.freedesktop.org,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
From: Vladimir Zapolskiy <vz@kernel.org>
In-Reply-To: <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 09:34, Neil Armstrong wrote:
> On 11/26/26 14:44, Vladimir Zapolskiy wrote:
>> The series extends the NT36672E binding and driver to support the panel
>> module, and adds a device tree overlay for the SM8450 HDK display card.
>>
>> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
>> module based on the Novatek NT36672E display driver IC. Unlike the panel
>> module, which is supported by the NT36672E panel driver on the QCM6490
>> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
>> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
>> Compression, therefore a new panel configuration sequence is needed.
>>
>> The initialization sequence, the display timings and the DSC parameters
>> of the display card panel are taken from the Qualcomm display device
>> tree source for the panel:
>>
>>     https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>>     tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>>     display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
>>
>> The integrated touchscreen controller of the display card is not
>> described, since there is no binding or driver support for it yet.
>>
>> Changes from v1 to v2:
>> - updated the dt example instead of adding reset-gpios documentation,
>>     and the GPIO polarity is now corrected by added gpiolib-of quirk,
>> - moved allOf to the end of the binding (Krzysztof),
>> - reworded the C-PHY link description in the overlay commit (Konrad),
>> - rebased on next-20261125, and collected the gained tags.
>>
>> Link to v1:
>> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
>>
>> Vladimir Zapolskiy (10):
>>     dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>>     dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>>     drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>>     drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>>     drm/panel: novatek-nt36672e: Support the bias enable GPIO
>>     drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>>     drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>>     arm64: dts: qcom: sm8450-hdk: Add display card overlay
>>     arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>>     arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
>>
>>    .../display/panel/novatek,nt36672e.yaml       |  40 +-
>>    arch/arm64/boot/dts/qcom/Makefile             |   4 +
>>    arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>>    .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>>    drivers/gpio/gpiolib-of.c                     |   9 +
>>    drivers/gpu/drm/panel/Kconfig                 |   8 +-
>>    .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>>    7 files changed, 772 insertions(+), 56 deletions(-)
>>    create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
>>
> 
> I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
> the reste for Bjorn.

It might be a route to move forward, but if 3/10 is removed, then I believe
the rebase is unavoidable, because there will be more or less trivial merge
conflicts, and dts changes shall not be applied as is.

Perphaps I have to ask Bartosz and Linus again and be more explicit to get
their ack to the reset GPIO polarity fix.

-- 
Best wishes,
Vladimir
