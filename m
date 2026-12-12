Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046693;
	b=xbchqjGCSNPmWHpp+beG3f9uvHhg5jKY8I/3ZCEQXcSkoRds/h34W42JvbAOQu3lJps1
	 yqEVI4WpgW1dIRWi7FNNXzWxi8H72b1ffZYcPrObNL7lt2Kw809Alcdpy7POluGOVLerE
	 cVSYkr07+yjiqjAryk/HAZGbwpo9/kWxa8+QpEtaOdsIkssOOU3nu1prM11li7EEEnBJg
	 s4XGyu67Ak9nBkS/zDaGnye9pvI8vASQcybSklAOcyVu/Ic6V07fx/VQ0r1LK2uy51BZJ
	 ZqyQaOBrxPVEpqqwBpM1eSjB6OyYIe+Kvbenp+jSoT+gmY6HL3IoOgJk1dXlCgohQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=YImgPvX6DEVXuMO/T9zEWjlJd1MMKZFwJhom6qiWEcB9ZBuQp2WkqL6df2/LsV6rqSNs
	 5M1RgsOejNLLJ3RwhEoGomJ9DkA2QcyM9ytr/YSSQWcwI8fPtuKAkefz+MZZoPTtzY1gy
	 fS6/xELKxNkJqHgkmHYAfVCbMY66wVtodWReKgqeKV4aX8e8sWUNslpkS5As9Ial9J4/B
	 DwSQ0yaJ4aM/+otZcohXBZi4RcBmBzQxm7m/ea1NpuSiICvGSVn662nCToyqnJ3uh/DuB
	 zpOD0zYx/0LffHZ1qvfsXMOTJYyFIv2MM5WFjm1AXHhHF43KqwyKDQOPv+vEAJeW49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcApE087;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847FB606A689
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847FB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcApE087
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so192565e9.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046691; x=1797651491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=PcApE087CZ6bTRJuoHHCjRT/iKMuVq8MPmI5ejHEiQEAw3c5rbYS5TaiMECJ42n4dA
         oo8A1jwRn0WbG4XssLwLp7Ws9PUCZgqjMaVU1qhwCobHE1xIndh1AWPTAUxZutQZJEuP
         bIcPIwQrcKoLImhuR5UBqZzdNlCgETUAfFRZZJxxYixlnYDBUrw3GNUgkxvU6o3rgzwj
         Uj78Z8P580BJDbdJYG2P2SQpGqwc4dHYzh2CBLNv3EFZJ/jPrK9Seag9tsV+6PcVk2Pa
         5kYMjgcWms2NP9A57i1O4myuxyS/y1VQ8l97dIX/l8bf56xoZkbrJi3B+MY6Vdx/1YvT
         vb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046691; x=1797651491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=dlbbh8+AhCopKfiRpJRfdP5CeS1f0iniEfI5wnynQsvJknYclaeLaugO4860k7Rke2
         VFQunqTp13C3GKFYwFJspGu9RjrqAHtdGiXE64e1Kyr7jhk0Sx+Bd4q4gam+1pz46qcB
         B5Rn+XmVeP1LKVOgRq27UDYpdDvnAJZAhYApI3xO5z7486UIaS2G2A3eoGQ5zs8FK82U
         mvyyBMUvBIB+EO9lazSzC4NOrynGyw5+QGb7cctL70JC5i8QHziOF9Qs/oWoGw5L7D+4
         UCLF+3NQTm7l67zdEuuSDJfrZIFLNd5Bj+onP8QzyGHeTWhlR2nc7gZg2/NPN29MNwGO
         fFVQ==
X-Gm-Message-State: APuU4Z9lU5B0IKrmaznCO3DzYZQy8jsWpzqK5cQJbf8pc4UYkuS0fstG
	hjGiEAU901r0EK9QOtB3TUwLkBm7vGVWpVdYUlsJsqExiwcJGUlaTl75
X-Gm-Gg: AZFdTZfm8vHSUBuIC1jHExlbyEel6KmsMUOUeLGSlmEC8uYurvjHP5b4XUjK5HMQ0hr
	XMDhBePRVJbjKOwfnhS5fL8aqACWdj5ZZtgJOhFVPgMIWiIFFdLemSTgx8rxB9pGHVd7lhq+9b2
	jQsJy6tX3upFFDfiwSymtreUftUupPZEnTTEwA+/n+DZQVTXc0yIBTyFgH39gjfXfTrRaDrB9fG
	G6/7soHMMLRGlbkt73zM5fb3k9fjZSwizT/PVkxbNtfpGVyV3H6jqUbk4SjmhlgYahSacPElWxD
	nV7j1PeaSETdwGzZUIWBxrAtwfay8tMXmqNjFPoOLzFXOkIyTdrTO5c6E9DRyQftVQZSJGL9Jzm
	EJocMQaIK+c2Rn3vmmaDb0xbDlBY+2rnbZm4oXTZfKLPtf5Wl6Hmne3k5FG9BQqd+sl0Q9dlRiC
	7JXmkB7NY3bee7CsYhwS9f64WpdStHoYchFfV7kZUwKar6khWZ8cIqp/lqUsz8PzTKCHSfwO96F
	8ZLpNUIfnOBm1Rr5aQpBBzNY+MJtPpKOWCvrhbyvGHch1o38v6Aq7IPrQWxx6UmQmEV9+J4Gck7
	kyekk8bJpsSI7lm6oly1bgzabij51auwgfxFhF89oXFj5/B4Hl4zr6zfRKWHIP7xK5xXzqL8NiA
	8s6F6YzhDQE3Gpqwx3beJe1rG8A==
X-Received: by 2002:a05:600c:6705:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc34d2d086mr5919435e9.14.1797046690891;
        Fri, 11 Dec 2026 19:38:10 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sat, 12 Dec 2026 04:38:02 +0100
Message-Id: <20261212033807.32422-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

