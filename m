Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823619;
	b=d5jTAEeuzNIaKGyCFsvAUUmYQ7QF2T+4iyhqQ4Bc8CYNF/JBz7Hw4D5B+o8aMh48ZvzP
	 SsQ0Ep0XETdiXE8+WTlMs7uJcgfaHV41RT5MQqemNa1P9U2SMU9BI5CBiDWsU9TFhVUa6
	 1YCbTxB035AqA3si48oF3PH9vv03N+XmpPZDiwNXm6iYGdJo7W/aHVWfxi+YNsrtliE1n
	 1zXXwGrX/3nuLK9HNfCsVzNQX2qL9Z3P4mwYqLJG4j/CrLoyE2EqgKtatjuHsKizXZeFI
	 v9fPov/+Wda57hNo/OHKgiDu8E2AO59sOBYKR7hZYlH4h0VXH34eNiypQQFg8MEDQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
	b=oZiIcEfPwAt8jwYCDIyKkLTUqd64/W6B61MCS7T5dLe8Et500BIkkK1ZDQcquf3ZR+bv
	 LutCoCsVhTSgtHXM4MVPvrOR3Lr3eDQujDM2rHte448zBLJ1x20eSMaAp4UDciVEAujV4
	 u1MCteNtKx76+Yc42/vQCXKDDObkd/GDgxKevxEhFcntvYlPF1NerdUoQNWS82RcX3431
	 M+6NxuUYOg9NodWaFfSBiiCrbslS6egKKTJNO9RDafZwXRGrGurlV6RaKZ8siKhGjsjI/
	 eLOKaMZ/R9AecQ+FiNw0QZAqg3e0pNkU231kfNxn/Ol1V1TzMCbbUpqJ7HrZBoI++hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B744606A684
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B744606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952863b7614so1377554285a.2
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823618; x=1799428418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=sKudZ122bFkxybz4fFiY1W/glfs3UVOkumUvGdUCjC9WGGTPPbnv9DfFs0VtNTDOhF
         GR124pf+6i1q124Yxw2SEiL8Qi9frAiAf/4WjTQRuKqywIwm09jtkHPy4szfgSaWInOm
         Dsjd2jsaOVLJRrS7f67gj8Q11mhUHb9w9vm5OFskaGeABXSjp0qM8xZsjKkXSUM8nUPm
         1y9UG9lbfuJ2ako6btVhVpschzWq1aRQ8F/wQkTNyi+hVKeLnWFvOK0lbcOs0CVwbH4D
         0QQgMAT7Q6nkmt8YTDnfkQkx08M+6fHuuGWmsHQ0k3NfadXzYi4IbIxxzpwQPpDQ2zIz
         FOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823618; x=1799428418;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=VWLUak9uhx9wh2Y8WTVZxhDdkIRkC1pFvWGD25tIgDoaAmfJhE9Cua3fDSv+ydQgyD
         iSvQqVyo4S/ygH98DUq/3x0xQEEZxzUI4Wa6A6mUaoKodiN81v2wgtgOj3xu/8uu40zW
         9lcUtDplxXLG5mkk7SeWWRIUUS0legSLSwls4D0HM4gz0iumhJMf2pxBEmq5cRoREmc9
         tzHtA7Pt2HuNYqduY1cnUj4bg1KOafFIYDst2IOacaqplr7AHxBLxddAb+XaOvQbrUSw
         712ec5JfZcWn3ofDNayZP2SwQuhpXRZkmjbwtckO92zGC2XRIEROPR1056WkTWJo5Bt6
         TbeQ==
X-Forwarded-Encrypted: i=1; AL+hErEh+unm5HublrtPa3XTJOvPrJZAaYN3JwQYSzq5uvzy/DbjFd9S3XiGNBbIEjJ7cJtP2WWOXaUs3M4g@vger.kernel.org
X-Gm-Message-State: AB4q+uH3k6MarmQ0f4kWXpfCcCb81ZdEQYG7t2HiIoOV6DZ40OVUYj5a
	kRYEFtSwiO/iAUhq2P75/ISFp0VyRvBgCY/H3Bven2iH51C9L1985Dcr
X-Gm-Gg: AZFdTZdk+WImMKYsptXnvJT6y92HwKBwBA+7zvAwEEYiGn7/i3+qwdySYQB4bVxl5ci
	zbNK0DcoAJnA3woCnXeb/JBkPtDVh9s655yqQBNuvIXx6M3vF8PUCvAszLey0dSyFDIs3aAb0wP
	6QxuLrhZNilZCVis0dt3jcvGPqRT85XegWDJhLIkhJoBFmaQVkMaAh+GFc4Fcu/qrTPFfdo86zo
	QSfhYh5Gf+yEPjd2sRBrKT4i0aDUtFoxusI33t+1SPl5tKA79RhZhAHvIEEmjkUU67Tacgp/Xr1
	njfAI9ubg12RkTCFm4xKC77eMAA18qtKFEsqzbr2E/k4tjd3v5gypJvlNxTGPjyvUCcmeFBNPL0
	Kr2WVw9Bq3Id+viq3poEhdphvGs6KV5T2E3UFKdBBTeWOzeb36cs6/gciE1u6E/dfWm0jKFoHjq
	+9/MlmIvHcsBHAO0fAhaEEDZ0fG7U/GhRM2dKauTK2lK0/H1i5KpKDgjhuMtNS7i5nMACYUyrxS
	cvzUpruRTzQJeAfFpKpTP3OtT91yKkRQkkOMEGWAoDXX2R+kT72RGRAb4bt+UaZJBx17ZeVX3/n
	GVZvpNSFihA+pR22Y0Gh/TdDoBKNGWLhcowZvWbTQWWLVyDP/pNmLREWkg0YnaTzoOl+45na4G+
	8VA==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr6007732985a.15.1798823618317;
        Fri, 01 Jan 2027 09:13:38 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm1066851885a.42.2027.01.01.09.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:37 -0800 (PST)
Message-ID: <af62689f06ab32d1b21c8b429a7ef6e9.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 17:10:02 +0000
Subject: [PATCH v2 0/2] leds: qcom-wled: add support for PM7325B
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

v2 of "leds: qcom-wled: add support for PM7325B" (first posted 2026-12-27,
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/)

Changes since v1:
- Split the DT binding change into its own patch (dt-bindings: prefix)
  ahead of the driver patch, per Documentation/devicetree/bindings/
  submitting-patches.rst.
- Rebased on latest mainline (4282ca8931bb).
- Ran scripts/checkpatch.pl and scripts/checkpatch.pl --strict on both
  patches: 0 errors, 0 warnings, 0 checks.
- Recipients regenerated with scripts/get_maintainer.pl on current
  mainline; devicetree list and DT binding maintainers added.
- Patch 1 explains in the commit message why qcom,pm7325b-wled is not
  a fallback of qcom,pm8150l-wled (different peripheral offsets and
  interrupt; the pm8150l compatible could not match and operate the
  block correctly).

The PM7325B/PM8350B PMIC (Motorola Edge 2021, "berlna") integrates a
WLED backlight controller sharing the PM8150L WLED5 programming
interface. Patch 1 documents the qcom,pm7325b-wled compatible, patch 2
binds it in the driver. Tested on Motorola Edge 2021 with a downstream
v7.2.9-based kernel carrying the same driver change.

Leonardo Brstilo (2):
  dt-bindings: backlight: qcom-wled: add qcom,pm7325b-wled compatible
  leds: qcom-wled: add support for PM7325B

 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 drivers/video/backlight/qcom-wled.c                             | 1 +
 2 files changed, 3 insertions(+)

-- 
2.47.3

