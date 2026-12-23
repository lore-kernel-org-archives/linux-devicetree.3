Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013815;
	b=SGdsxN4IUz7wKvWXgbZ+qKP3ifPk8cqafyoY53JPAHLziVrOmVWnjOuY2KMGUBF0u4K1
	 p0SV7E2Ti1FPwYe7zCx8B+dQlQQCWU6HJ6WJ5X7Tyns5jNLG37ec94yFtF502xFIamDko
	 noPSzf+F8+lS3iHIB2ugV+XiF5IlHlsOIjNta++ngq1aIRAuqB7zXozratk1nCLIn6kuL
	 PHGQP6zBC1LbSN/WC5vZq6YAQKdPuLFtc/nmYkEvX8lRZWGtfLKBEbGdF42+i5qTkEFg9
	 CIOsxjfzRIIdSoDqAVIJAHFxPYYSFWKI45XEFZvvkZr/RwkpTXY7404dRIRGIjjr4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
	b=2Cx4MnCZN8a10YUmCqH6Frkx+tm0yZqEhuJkMkpxRw+fqm5dSTBMx+aWQXcyAbP9RTxM
	 vFaHVkh5GlfBVf7FByKeWUuziC7XfeZnzV3znk+bRVT5QC7VzfLhekOduz4b+r7fva/kn
	 YNqhLxu3jeH4BVx9AMGmmEljMznpA2gMk2Wr4zMa3DzsJVKLbBQ7WOXdFRDpikEazyk9x
	 m5KbOVGAdfrlkI4/MlPSOsXL3VAW3BpMhTiI6AXw8aZ/FIosIkBH5i+fW1oYQH0O/3WEA
	 OueKRYRew+82umgsZq0i6E4N0QHJlA7gbEAs0VMm4GrbvNxDk+skOoI8bC4DD95d1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE8C606A339
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE8C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so991153f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013813; x=1798618613; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=G3SGJIbtkrMIDG2wXbBm3hiL9CCqyJf9w+4TcOj6TXR+2JvvqnLkj54xig3XSnpe5Z
         ZZ6zDJjxNpNu+oULDNxHQOwCKbb36iSjaRfnxLiErIrnLevk1wanQUY1jjfYkQRceetf
         sW82SNkF8pK92AD9LAc9mUM+ZXCTLMj8LeAylRTYTl4qo8NZ1EtGjuYm6bz4HY68kORr
         whgTWB527VSwUArr0VxXaPxQ1KNKatO2GzBgzeU/rjDIjTpZMMGqsUkv7wPa8tIWc0I+
         gc2ZUIRdOY/bka2lMZyXu1BgzkB0aLy81VIZD4h/RfmuU6CY+uLG0Zxw8OS/oBGcMGbf
         QQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013813; x=1798618613;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=R5iBFC8watosb8PbnD3u4EFZ9n5rm+L2uimqqJ3nQQpHDco/8l6kHv2yqs64Z7R9N7
         kvpfDY8JroSXzU7Sc1tM8FnTVtC9EgRNWMptLTAPn/UzhzXwCyNUpixzjmysjauhvuOm
         WmmvaKoqs8JRbuABv43jQh3Pp6KEDv+KojA1CKqSh/1AoHsLrAPflWOzxx6x6Fs/x2ME
         KuUX9fl5Y17ODaUnOdOdbMElieUr8Ba5fCn4gpmz2PMEjlG0hL3jceipBBhWvg/z/Frp
         dXRnZQTvCTyo7+G8SuR25eHNzP+FQZGLoEvvtiIsbim6JgA3tDtGtdkmPllxbKyW2Bec
         2cWg==
X-Forwarded-Encrypted: i=1; AL+hErGHQyo8tIz1NIibtFx6wp9Q3MGg0LujiEALFJzgrFNrOJRWyHMpD8GLoktL2nsuBJ37XEIAjFm/U4k4@vger.kernel.org
X-Gm-Message-State: AB4q+uG1uCVyfXRo4HgntvRP4DxeeH5JjamrZuPPoWrlrZvCwSDw4Tzp
	iCM+SMjL6bqrBgIKNxKTXMEnKn4CRB34eO8VAyz34YQbHLc+XwgRXqM3
X-Gm-Gg: AZFdTZfACsh36OnhDCmoroWL9UgK5g/6zG6ps0mFcMsj6kiKN0vvFZrKxPsMeKEKhvC
	3extREVdkn9wHJPfnYopIi9tIZTDEcWDGHaYfNmnXZYbYlykqg6c8mwDFpqr7QPbbB3TlZVYfqc
	keJaIqke41sRG48jd+47LiX41Z6K9WhXeK8QtHwo208pl/ctnurpThphDJ5bf9gk9eQsj0jZVRI
	uRlyCODZz9jvn6qHpUFYj2xwqoOYR8P8ugCgG3MDKFPEi4gqwTAwoW3ObeEw2GiVbgWKWf4pBo0
	/Q/qfunbIvn8GsOxt1wCmMSwEM8U0yFwuz5/wHo/qKYv6jNkM2SkV1cm1rwgP6oJM8Mc49HdzX9
	+zkvinuUF3ps5uDqFqXMQSpLSGLXHaP/Rm/MdYYD+Y6VbjklrAtzF9PHoPo4PX1nQXiFhQ30M9z
	XdkYPdasqjV+qi0l1DDq7ihc5pmOee4/NcPSzVWp7jc7yYpu20NlC74aBqIAhq16VHeTNI+N6yx
	p99T3rSDvtzib0txWEyi4Nh6Bm71y1uc7wmUrF6rSkxziUIzFwUwadcaydSH6NYZnOagMtwoDB9
	Ea42ofgbHKq5BuJ2NOjivCZxbE0Pa0fFqdNEFLwIywGXToSEFfufDO3TDwgJud5RiV2r5iqCcRK
	TObVstm35JfxNXx2iY94U5VUMldBw4LFshgjUZfrDI6JzcqNmXSl1EkS1HJfPZbXJQuu6J7S4JE
	6Jb8D64yfHdOOB/Qpafpp+CokqiFjzhsNtGmtLqkoEBu2Dtwe5KQd3Jnm5aSQoUp1rvQ==
X-Received: by 2002:a05:6000:3cf:b0:4f1:497b:82f7 with SMTP id ffacd0b85a97d-4f1497b87admr621279f8f.33.1798013813085;
        Wed, 23 Dec 2026 00:16:53 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:52 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add OPLUS OTG VBUS quirk support
Date: Wed, 23 Dec 2026 09:16:52 +0100
Message-ID: <179801381206.356402.17576132083309258900@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Rebased on linux-next next-20261221.

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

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

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
