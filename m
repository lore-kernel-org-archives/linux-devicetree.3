Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977103;
	b=bXxoG3jjtuV59YwgaatuudxB4YiU/RjhFYlY24qbUFHJeDf6ntJmQHT50UlGuqQ+OxB3
	 QEoupuMITSlN6P3KfQeMpEOiba7efWwPqMHTP1SBx5SDgLcu/sSEWMulo7Ce4iD/r2nUu
	 Andspv7tJ6gZAkugTSknToCKrs3PCMbQD9h3gzdGbVshLdg5hFfM7Y1AjBXRIAAGygYP1
	 EJmtjUmBG7KjTu1I8ktz5SJcWU0dNh0xwtbB6NIpMV8fu5E7ppJ7pVSWGVLSgscs324s2
	 2YBoYPYEVyknc1mpWT9RqpyJGWx7QpeoRByTHgEqe7M+qD3gjHN257NM9lLqEOQt+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977103;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PqBnNCMzysRW7+Q6TobRB1NUwB3pfPZggShau6Cgc1Y=;
	b=lLYLfhUtIl2CBYwxdcxyXEKm+1duAvctZI1gQIMNoWQ3cAOIdcMczu7BkxnjPXHJgoAK
	 1KbtMpstD+kDomygJziykvKHkw3b3DyBgb3rnp3f+7XzfldkSReFHHjp/ZhJhVwjtzSSi
	 hHvfmXrsq9EuCEa9gjv8+U+mCXA+R5LifXBwXOzHAAbWbtm7GX7NPrN552jbB33TabpKl
	 X5VG/bIzFSYaYLwh4ncJa6VcuCHb3dsOA458J3rf5MM0xIDo2qniRD4PHzw0uup42UVQ9
	 BtEW5tAjA4NpDNtY0ELniuU9H4YnNRV0eZKQjGViuJG0KHcmzaShHatmFhY740GScfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDiXBy6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E492606A329;
	Fri, 11 Dec 2026 08:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDiXBy6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D771F0092B;
	Fri, 11 Dec 2026 08:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977102;
	bh=PqBnNCMzysRW7+Q6TobRB1NUwB3pfPZggShau6Cgc1Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MDiXBy6rTqm2uz2lO3oVOc20dAqCjubKpT+wQmxVve+3829Sxj9bEJAIqpf64sRsI
	 tb4yQGCFE2EmkXFgmXxotvKF21ahwnLl7tJ7qQ0dR203T1voGWJMRv0fsI18npBKfH
	 SySB0uIEFGdQkEtAYKJbQE6kwh8ndNdwXc5tzrg+iRk5fHT5yjt6alpb/P1XtSPicd
	 63mfuuT0xGg3Z41YtO+lQOFNUrM3n5LTNUwcZJ+lO+37srrGFL/lDPmGr4nOtuAgsU
	 G8VinybU+1pAhAqjbO5tTmDF5wpTIybIbvddjGV1ddH9jfRMLRgqeihi9hR31enwaZ
	 EMpHnwcQABhfg==
Message-ID: <40e699cc-62a7-4d78-9b3d-c3c41b4063da@kernel.org>
Date: Fri, 11 Dec 2026 10:17:58 +0200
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
 Jessica Zhang <jesszhan0024@gmail.com>,
 Ritesh Kumar <quic_riteshk@quicinc.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
From: Vladimir Zapolskiy <vz@kernel.org>
In-Reply-To: <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Neil.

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
> 

I believe patches 1-7 are ready for picking up now, if it's not too late.

-- 
Best wishes,
Vladimir
