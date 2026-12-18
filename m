Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624310;
	b=syVq37HaH0ou158q0xU33nLjbvf+nQuT/wARnvtuSQKNHt1DQ4RlAPpmE3M+bRCUmyzI
	 O1PmYFS8CU67dDTvKJn/Ynau3BdWxNdIagGftqaf6Xm58SS14mqzdBbsoh0lvMffoDBUJ
	 sWW7RkIPaB5AuFI3ZFmT5ev9cOVxFx3E9+uOXVuRv42avjmjJWg/Rj+3WXq6hCGru63At
	 RrpSRGtKG/eDMTFgygTBvchwpMeGjblTE2NdHY9gxgaMaJl+O0Dnz0FrfoCRXlpqsZj8G
	 hPvCEtU+VakkYAswmUNUxhVL8pUyKm0+cChB3iDwNcXmFxL1XSXGckIjh9wvE21rXvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zUSJArQF8ZvzvHOZ3mLuaTx4SH8oM+SpkrjENstcgag=;
	b=KfiTptZS/J5MPYgKdZ5lwpm4NGDq/TTmympSxmbg6I0fSCQVA9bPcNRDWVtrsSPzMyvK
	 Kwb2E8r2kQ8asgA4b+YA5g902qTUs6bfxThsW5sGPixUI5TuhuZ64OkKPhKjuwAdg1x5X
	 IJKY7RfOM0YKEhih3ybHuNcYzvzKPqA7pGvcwr1n4TXqRsFOTpjf0Bre9HKfpNSOdvIrk
	 7+XJkDB+wCtfg35iL4EHRl7vTDjWF865RMd7pRL2Zdji3wJ+gxE1atxiXQjDqkEa9GYQi
	 zNUx8jVp+KFp0eZpQBpABJtV1fkc7IJMaO0F6I1EvmZQhBu9Dn6uuE5aPRMgku4IbRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lu0FlxId;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19522606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19522606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lu0FlxId
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso6785e9.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797624307; x=1798229107; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zUSJArQF8ZvzvHOZ3mLuaTx4SH8oM+SpkrjENstcgag=;
        b=Lu0FlxIdn2WYOSAe3lxghsDScRYpI0IX9UqadcfcC5aQd03DvI4Pup8wrUuPERJ3q1
         AVaQi7IrIZV/+ZnsjssPD41Giwyi3ulqcZTU2aiCxOARmMd6u67mMeqNgZENsSF9Gdla
         9sOK3ALBS9+4xhwxYWO9U1TN/P7eCzirIZ/pg2eFY2/HaL6XmwTp/K6KdQ4JwWc2jHHV
         o0yLoqfvGWfJHVoMnVqxsRsVQjJq4WKOxd8yRug9YNvzuqu6ODpV+0vbEJRjseQtQ4s3
         N1JwGuDwKaEEWofcMlidhaBmVpEHXWEAE1V7xTerIzm3JeFZK2jXVFEbiZNlboIH6LBs
         /pWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624307; x=1798229107;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUSJArQF8ZvzvHOZ3mLuaTx4SH8oM+SpkrjENstcgag=;
        b=RXTEI7wgq2J6MDiF2o+YaUt6i0JfVbVYxD36Fu5PqyDQAXpQBNP4eYZiSrboOb/Fwz
         VP8WXvRB0JZOaJKg+45jGytk9bMm7gzdcRb//u7ETdDaXiRSjkjb1muFgSIWXBJhXwCo
         xrO8J9N4Pnxllqvnly8AntI2rqYVEEQjoQGnQq9PZUYDKEskHRyQ6RHcQPxZ+NV4ouRb
         xiePugkJxiWFE9KBMWZ89GtlGhrIm8fTCWx+XXp+BAo/u00CWMSMHM4Y3ioQxc814l1I
         YExgspXAngaddWgahuzWpBjY1cuGz9VHePlrCjNWotX0TLdNxHu/n7uTM9LQnE+cbfPF
         pS6Q==
X-Forwarded-Encrypted: i=1; AL+hErGZlRalDFDIb6cCKjzWnVag3PL75ieCiBK4xgANRPAd9OgWQIv+Emr+dN2jbFQ0I2vVRGyPLahrzK3Q@vger.kernel.org
X-Gm-Message-State: AB4q+uEg17CLzTA6GP5PhD0IPo2jqF8Qsk6Qtq6BqTGe9RtxBehpsgil
	GPXIoQ1sh3GTG+ff8e3q7Nx2+dT1lUtRQM7YYbI75XPVipcDh364v7PmIXK8CJE1Ng==
X-Gm-Gg: AZFdTZcrKfs0Hv1hH7kX5/u9KWgj0rdv6H+aE0u+xL2nnc3tYlPBmB9eWROYmaoHOS+
	RByiOcVbJc6ucSDojaG3yBRIz1LDDSDt3ok7LuwP/X78YdwewXyojMQtsOhpaHXmQ8mFKt+Jk30
	HuZvK/E5xTXzvLoQwNQRYkUX1GtGvTatAXjT8a/U7E0m2oNYWTk8HGBjgBEilt9rVIajQrdQpH1
	382ahv/w7k6U8KH4wJMiRFjr5DcVdxVl9+SGztvl2fmG8SjJARkkaqy81zsh2kWnnydMcy01Ecq
	KAMMDztrSjy11DmFRT7ph+8N8HfsSmSz2tDg9keKeivPUrHGciUiJIZ82WnhspzTNksDqYaim5S
	ieQCkq7FXU8jHfZCd356vUMeTTFXyoTo3S59GnTEm50D1phZIw02g4/eGoV07LeeP4iE0hPi0zM
	1XIaABldf0bGTrBLxlwfPd7p6JrOq1oTx5gWabW3K/m+31IxZyvpIImX2qn9CompCQlzXOd9b13
	yBXgjqikSPQ4zA56gUqR+eXlNaH+VQCN3UTPihM/0/mPkoIonWAruX6rxt8EfOdnMuO0nS3QJhe
	0/fz52DuUal8OFBhZl3rFjurS1GBkznof+vmZUivCuqGINJjHtEXBkaTAMqMbUpnSEgYTpXR3Og
	UDIpNUmUqOPj/I2c2
X-Received: by 2002:a05:600c:2e4c:b0:4bd:9327:b06b with SMTP id 5b1f17b1804b1-4bdb01b2f0bmr27095e9.31.1797624306978;
        Fri, 18 Dec 2026 12:05:06 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm23127891f8f.51.2026.12.18.12.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:05:03 -0800 (PST)
Date: Fri, 18 Dec 2026 20:04:59 +0000
From: Mostafa Saleh <smostafa@google.com>
To: jens.glathe@oldschoolsolutions.biz
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/7] arm64: dts: qcom: IdeaCentre Mini 01Q8X10 Hamoa +
 Purwa
Message-ID: <ayWR681o4p5pCQz3@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>

Hi Jens,

On Wed, Dec 16, 2026 at 12:23:45PM +0100, Jens Glathe via B4 Relay wrote:
> The IdeaCentre Mini 01Q8X10 (board 91B6) comes with Hamoa (X1E80100) or
> Purwa (X1P42100 / X1-26-100). Same chassis, different silicon, so Stubble
> and the DTB loader need distinct compatibles. Split the board into
> x1-lenovo-ideacentre-mini-01q8x10.dtsi plus thin leaves; both keep
> lenovo,ideacentre-mini-01q8x10 as fallback (already on the qcom_scm
> allowlist, no change there):
> 
>   lenovo,hamoa-ideacentre-mini-01q8x10, lenovo,ideacentre-mini-01q8x10,
>   qcom,x1e80100
> 
>   lenovo,purwa-ideacentre-mini-01q8x10, lenovo,ideacentre-mini-01q8x10,
>   qcom,x1p42100
> 
> The rest fixes the common DTSI for both boxes:
> - Hamoa EL2 DTB, like the other Hamoa boards.
> - One 3.3 V rail (TLMM 18) powers both M.2 slots, so one regulator
>   for pcie6a and pcie3.
> - DMIC sample rate on lpass_vamacro (no mics, but it provides fsgen).
> - Drop the unpopulated PTN3222 repeater for usb_mp port 1.
> 
> UCM [1] and AudioReach topology [2] are online, too.
> 
> Tested on:
> - IdeaCentre Mini 01Q8X10, Purwa (X1-26-100), 91B6
> - Hamoa: compile-tested only
> 
> [1]: https://github.com/alsa-project/alsa-ucm-conf/pull/843
> [2]: https://github.com/linux-msm/audioreach-topology/pull/74
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

I booted with EL1 and EL2 dtbs on IdeaCentre Mini 01Q8X10 (Purwa).
USB, NVME and Ethernet works.

Tested-by: Mostafa Saleh <smostafa@google.com>

There is one caveat, I had to add the serial console as I am not using
a display, just curious how do you connect to uart14, it seems to be
wired to a bluetooth chip but why is it aliased to serial0?

diff --git a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
index fd21fe72f8dd..17ee74ab71b4 100644
--- a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
@@ -12,7 +12,7 @@ / {
        chassis-type = "desktop";
 
        aliases {
-               serial0 = &uart14;
+               serial0 = &uart21;
        };
 
        wcd938x: audio-codec {
@@ -1061,6 +1061,11 @@ bluetooth {
        };
 };
 
+&uart21 {
+       compatible = "qcom,geni-debug-uart";
+       status = "okay";
+};
+
 &usb_1_ss0 {
        dr_mode = "host";
 

Thanks,
Mostafa

> ---
> Changes in v2:
> - Rebased onto next-20261211
> - 3: Makefile fix, v1 clobbered the purwa-iot-evk-el2 rule. Delete
>   pmc8380_6_die_temp too. Konrad's R-b dropped (patch changed).
>   Reported by Sashiko [3] and Mostafa [4].
> - 4: Makefile layout adapted, R-b kept.
> - 5: rewritten. v1's PMC8380_3 GPIO5 + 2 s delay + always-on was wrong.
>   TLMM 18 gates both slots, same as on the IdeaPad Slim 3 15Q8X10 [5].
>   One regulator, no delay or always-on needed (Konrad [6], Sashiko [7]).
> - 6: sound-name-prefix hunks dropped, hamoa.dtsi has them now (Konrad
>   [8]). Retitled. Tested-on tag is plain text now (Konrad [6]).
> - 7: rewritten. The port 1 repeater is not missing, it sits at 0x4b,
>   not 0x4f (Konrad [9], Sashiko [10]).
> - Acked-by Krzysztof (1), Reviewed-by Konrad (2, 4).
> - Link to v1: https://lore.kernel.org/r/20260905-x1-ideacentre-mini-prettify-v1-0-9a87882973bb@oldschoolsolutions.biz
> 
> [3]: https://patch.msgid.link/20260905094245.0320B1F00A3D@smtp.kernel.org
> [4]: https://patch.msgid.link/ap_qwdz-3WibXRjq@google.com
> [5]: https://github.com/jglathe/linux_ms_dev_kit/issues/112
> [6]: https://patch.msgid.link/6f14d260-b8c2-438f-957c-8a169e19bce7@oss.qualcomm.com
> [7]: https://patch.msgid.link/20260905093608.2DBF51F00A3D@smtp.kernel.org
> [8]: https://patch.msgid.link/1db9a798-4935-4fe7-a2a7-a66791e75a6a@oss.qualcomm.com
> [9]: https://patch.msgid.link/60638819-77e0-4d7e-84d0-00afa430b398@oss.qualcomm.com
> [10]: https://patch.msgid.link/20260905093945.555901F00A3D@smtp.kernel.org
> 
> ---
> Jens Glathe (7):
>       dt-bindings: arm: qcom: Distinguish IdeaCentre Mini 01Q8X10 SKUs
>       arm64: dts: qcom: Split IdeaCentre Mini into a common DTSI
>       arm64: dts: qcom: Add Purwa IdeaCentre Mini 01Q8X10
>       arm64: dts: qcom: ideacentre-mini: Build the Hamoa EL2 DTB
>       arm64: dts: qcom: ideacentre-mini: Use one 3V3 rail for both M.2 slots
>       arm64: dts: qcom: ideacentre-mini: Set the VA macro DMIC sample rate
>       arm64: dts: qcom: ideacentre-mini: Fix the usb_mp port 1 repeater address
> 
>  Documentation/devicetree/bindings/arm/qcom.yaml    |   11 +-
>  arch/arm64/boot/dts/qcom/Makefile                  |   10 +
>  .../qcom/hamoa-lenovo-ideacentre-mini-01q8x10.dts  | 1190 +-------------------
>  .../qcom/purwa-lenovo-ideacentre-mini-01q8x10.dts  |   45 +
>  .../qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi    | 1180 +++++++++++++++++++
>  5 files changed, 1250 insertions(+), 1186 deletions(-)
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20260905-x1-ideacentre-mini-prettify-a5d349d8954f
> 
> Best regards,
> -- 
> Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> 
