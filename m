Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012581;
	b=WBtq01n23LW7V73Efye+mAxlgz7h7c5TG+Pw9oG5VpqOU4/rCFjjsFtJWlrybcgbvOoE
	 ng6sisRV6291dDv5E+cZHVIYgIdv3kY4DI/sL5uX4p5ZJY0CID5qtbUlAve+mQBMTkSnK
	 w42v6w+nxidrjCmjTB1lk+dCfa0dIDvcPzzJ+qc++9k59WosjxeJKBBB60NcGe4oJlV8u
	 PdB/dOvPKYPjMAIz4D0AkcMWS4dPOnz+V7vBTBP8QIOrsa1Bp7eBn8T33XcE3PyMIdw6d
	 4qSAgabsiUeq92ZoX1aJN0c3HmDk7a5xMpp18wlLzYagYOquy1Iq6OvL278fxTRmuIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
	b=mYde99Z+mV4NmwM5xSl5zUhA46eC+W55swcFU6UH+2YsAa6Kev1UrDN0sSQVIBlvMNLR
	 wyjM3ZcJMfXijqj9Sw8JZfJFBNDxRUojWaAbVnPNUnAQqXjH3BzAZCrCyH9yoOF2lSfyl
	 fYrmah2AqcENG9fJUqoArC37bFQA6m2qXAl5qgtJuv862HH/y6NE1esjmMHTJaNk9bPzs
	 2TI7NCm8HDFiBDjST6YzQZPaic6iuyQb/Q64PvTUMe6G3KXpZuQC4yx/hXXTo4MH2daDI
	 b/MQdzYHPm21Tda98/YpiWkeb18xrAMuFivvjm4f9FMJHoOfB3c2TbOi5lj2pZNvQuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5066606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5066606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1805825a12.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012579; cv=none;
        d=google.com; s=arc-20260327;
        b=TLTziSwMd+Oy1CvYKkGCZvilY0n5i48q4+Nq/3cUvi8FVUSXq1w8BMmJTAX9NqVQ3d
         +AqCNL6nmiRrhAswRiH4kOeIw2kaC/0h89KO9OR11rJnVCgNzE8QonqZgVzRNNoYZmZO
         z1X90SXly0U00G1UdIWrF6XHBK+VwsfFNSmqlNrkpTuKcTixiATTVmnXRkF5HufPovAU
         abZn72PuB4nDuXtLfNhg1/8vSPJFBKFvLyxLfNchAjAbof8N/JwNflACAOTfP1rPzXEx
         92DRTrpN9nBW8A0e+tLJJdmzdIQNGnyoLIXD0iURMkf1HXnNOnWmrSnSGgv3t1/KJW/2
         8pJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        fh=6jeNZ4QK+7DWPJ2Ni9phn3TjQWp70kHGMecplJ4prSU=;
        b=RkLyGo85HzlRgTH3Ww3PhZH7SbqQRCEqWmVinSt9ON347gaNyH49Mv0GhiatxuKjnS
         SEm8l2r4SFWseFsIpx98bZ6Idbx7/NrXi1piOjfBel3G1pOiBhuoijvToiuil9vOwY3G
         O81rVI+jRmMr3csuWPqAlmvetVYHxqqrzoqr19OFegqvIMEe2C2knIxIHIxgOGUqSDVC
         G+7xt5Vfm+v9VAvP81axApHzusxSZhy+XWEN7K0SNd3XdKhTYD6tw01CioNL2zl/xlsX
         FJav/ZtGgDD+sIf+WGQzTu3Sghd3ZQc7YsYN9Kdyf2bLOmtwfbwkpG9FQ+uE7pxaZgO3
         xhwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012579; x=1798617379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=q+ADebsLwBK6zFff2/9Uq8wnvP8OIME+QisWaWUH56ho25CgiPlb5TWAG18NlLaeAr
         +ua8IoZaOxazxXnCWBcGnESvSpgaSMs4F89rLopwPwhLNIP98CUc6wDS8ki+fiznuDpq
         VhvVJAuVwUbf2m7QoVyf/XEFaktBVTjaVHNlz1SoIC7kXR0OqUbnTd5RuxAwx0dLyDPx
         dwsoo+LHMvzMBeydkfvMvHP/Mdr/HlD/YVNTeNTLHu6oItSg0Uv+MIuhy+bCYhdbnx0g
         Nuw3UDi1bgPlOtCk/0ubgjUqxFf934+GPF+EtOU0mJc1remNYBtNkXD/GKxm6eMkEp1l
         QMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012579; x=1798617379;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=OkzKRakJxLq2tI5PNezIwmp/8W7XDaehT8epcKLtMAKoaSl1BiE4jqFXBlvS/eFt/d
         H9R2ioFY087EjLxHGhO/nmD14/Y6/GMoPPSuzvNozDx9Kunht6GJaLhRToZpl/9DfPu9
         HU/+HUNXakxZ1AElRrSOJR+7ITFg0KsuVhlPJoDDw5RPHGe0KsOZJ5dhVAnsgQ3uB80I
         /J1RrAlarROaFeEm5vfIcL3sbPxzThG+zIHOm0ANdMRvlpeyRj/b0I+6srVkAH7Y+l/T
         W/TajW5ArdCOvbm7C3XuAIm5dzMkwJ/rkrthbHFmQbseLAvs/Su28XS79k/8Wt87D9va
         Tuew==
X-Forwarded-Encrypted: i=1; AL+hErEECV352XhpglAs2QY1J09Cl14n+nim0DeFNGonHRBmncz3h4Hm3oZTUsGPIoyJVoyfD0tIs1b6osDt@vger.kernel.org
X-Gm-Message-State: AB4q+uGWjXgoD5z4aZi+lq+g6yJdDwhlpzdsCj8V0TdS26xoxsC6Jx05
	D0GK4ePxlvKgazZwPqlwSpVaa/wcd1toj6vj5WMg13NPvfLeb/Rpo0NLMvcxmOqGpkiOGq6+g+K
	lwJtmK5DooLcFTTDUjhy1/ZeU/BYHSOk=
X-Gm-Gg: AZFdTZeE/YWL8sjQL46rnxCcdt+kXDD9S+GPaI4g+sxo5b8ErRlpZSDWec6vfLrHEQ2
	jEJiOliB1c8pkVFY0wTYz8GrTvQ4RMpy9lMUgLQIBL1DLVHeFCY7Ggo15csYQVI61YBap7fPiZY
	1y7VcjzQzB0qKo9cZDH+/2b9vi+8uIKA27yxpGT5EH6km3V7Z/OLd+c9jXUEBV25ZrX4idpM1kr
	oghVO5QhXhtcJjGAd9RP3KEEpkq0nUDUq3clPhTi3ZDOqb8Q8SAxdPqC3nv7Hw+wMBKwvTx+a2p
	rkDg8iLWbwYdQ62GDI4T/g+sgZmr0IfEZwLVb4pTWa5RPtS/XgdnJg/7btMBz7CU+GM//qCWZ0j
	erPQh36XHZH13sdwqnFFCItjZ3e3c0YtLNX9h7wvOxYRngnA1aWbkuH4WecmzufgDWUvPC7S+Zl
	aha1XGU7xUtE9UFa2aBRTZ9eArJI+j4xON4GvFvdiK6EEjTVtIL8dDJipKhXxKSlf2rfoDcmdVb
	fcmtvvP0p0oPrU6aSGU0FlIJ102wzf9/FwrW0LAFR800b4lnyAuWFm6ZSob5mf12wkPjYvZ4qvT
	c6xBHA==
X-Received: by 2002:a05:6402:1d4e:b0:6d1:98ef:50ee with SMTP id
 4fb4d7f45d1cf-6d2ffda386cmr2948420a12.34.1798012579186; Tue, 22 Dec 2026
 23:56:19 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:56:16 +0900
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:56:16 +0900
X-Gm-Features: Aa3M54rBp2iDbxdQM28SqBrLXMSsxoMZG2LAfiG4A9_01zRc02k7_dp74wUK6OI
Message-ID: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
Subject: [PATCH v3 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v3:
 - Resend the whole series with a MIME-safe client: in v2, patch 1/2
   arrived with its "diff --git" line wrapped by the mail client and
   2/2 never reached the list. No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

v2 was prepared with the help of an AI coding assistant; the submitter
reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
