Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977922;
	b=ggMr+bmMj75MNa0iA5VYEbVPc12kwklNFhFWKPHisLG8E3AqBghUZ2XVnd+3FWw9UYjC
	 6D/HQY91uykvPpAJuy93mXR4WOn45B2tNfhekbiQzAfj3TwrC5c3r2/lg8LJIDvuaN340
	 ZG7vv+83BUgBZfTuSu4bJDtJElFInCf75S+SeO/+J7NxKCzwEX5MOTeRyk/AA1xGTlzvl
	 2I5putpQCgnoIxpkBljQDNqKjZKhJ/lzNbyoYPvrKNQrNBkx1t3LF5u6s0OOeYG44WPgj
	 CVmnN2WLq64oP65SJDghcFiDpzOLAESv2lUkSMXdRZGjg3CCWNLR865d4/fgX/XmB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTzNZ4PzXzYEKOZARwwZVDD6ejQ5aF+SOj6FdG/3IJ4=;
	b=hwLdrg6pm/cfYBUdb8iK8b/B2RDvlyw2siZE9UprCbH4JBFF40S37gQO8ruxf1P9VkmF
	 SHbg6DQfUucvp/jbPLyST0jyuKhOX1ZkjZ9Q9/T1jUoT39WxG8MSEvhpScGaRWzpyisei
	 6oXDIRAe1r0Btfj4H+vDKb8rPvTQqSqgDaaDr2Z2qTCzVcQjNOtDk2ZX6xkWyVY15qtbY
	 sK3WuJh3/siPzA2ycFIYH+K2BPjuIRRi7NRXuGBtOC/oR7id9KFDIJO+vqJ7fASSILdUT
	 Dlm7iIQsWeUDMsI24g/xqrZcY8feqiCPRQ77TnrbygtAh9CE4iAqRDUC1PT6sKW8fDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+Kz6aSc;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55888606A327
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55888606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+Kz6aSc
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a194350so506928866b.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977921; x=1796582721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTzNZ4PzXzYEKOZARwwZVDD6ejQ5aF+SOj6FdG/3IJ4=;
        b=t+Kz6aSceROAXkQEOPQiooSBP9YELDKeYZC1ZFBrYCgg5op0PrNDAfU6D7hG53fJ9C
         MLvVZKHWill/RIj5LG2nQDuP4O6yzYTmOeS2SIaLKKtrX+UvzEBjxb1Rk9YsznWyRMaa
         Q6mf4PHXhVcw67n0nuyt5OlaqoXW99c9Oe4k4LWPp65UX7O3a+1fSGI5jdF9HUC8t1D+
         AVGJiBpkhu/UFM52U0HmtAaQYBf5AmXzHU3XTTV4VHTJ/wf+vGu8aW3yMr5NvxPojRnE
         9Rjty15njE/3GHCcuIyXKS9Ly37PBWyGZ96rcR5+YWIFrblFEaDtRP9Ztivdbo0pgW+7
         l/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977921; x=1796582721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTzNZ4PzXzYEKOZARwwZVDD6ejQ5aF+SOj6FdG/3IJ4=;
        b=JGDBbQ0niBQJMdHubbGbrXXDGhzYPruT54+7yL0JAj/cJmKWSK6+ns2xwK2t4Q9PP9
         foGMohdGLWQi/Y4sv9S3iQ3uwYVbFmHeY5XaACbhpSTT/n0H4SFYeNWX4WyFFVMwF8gi
         C8aT3Zl3RonyUe/JoImpmd2UfjLz+QIljsOFdhzNaraE/3XTjq4R0ecei0IXwqSIa/AT
         s9wa7yGmw5g2bC3qYm8UvVMDWe5DvPWQsJ2e9Gqw02/ClZ0oBhm/Q2DVp8VXwja0zhI5
         aHHZwpTsmHpHvuZJIyJPNswPdTuWoqeEM+/G5+69yGv3vnB2wh1tRgTWLrIlRl7Oepxq
         4M2Q==
X-Gm-Message-State: APuU4Z+aeKxiAIcoKgBgxpl5e8vIHW2/wNSaZvpeTV0F2BulByMsxv3T
	6Eftl6HzVrRE9JopXktE+m/LwImVqrpEfNO+MaE4V9LxZiFrPSEusg/S
X-Gm-Gg: AZFdTZd0bqtmegncSSoclsan3B0uhOoBsoc5JOxFRhQsx7scQ5YDM24GTSO3EAxSrmF
	3+Tl6nMZx9IP9q6llkX+xd+b+kd3VG+xdNBk5SwVmz2LSW5NHRyCknztuUttlEcilwoggx1tAz2
	XG4FzfCD+IUkkeU4VxEqYckTm6Vu+dE3Zg2PbRVeo6eJk9c/3DiQqAqfs2YYVbm0mu2wGU/rotv
	yrzaKXZ/SrlIpF3siBclpA/p15yIA4k9e59w51ReVnzD7OjcCeyde/PuTnht163CdC7rSN44RW+
	gUuV38/tnCQa7Li+kcgkd9VJZuj72JdlbrkrDJrInwapfc+YJMIYR3VFsEi0TkIAb5iOuPEKT7f
	Bmbv6IXqp4cQqsXzloaAVEkCNfknlH3xyeEXMMZQ8JZ/xewYVxhRY0V9NJIcu75OA+D69XFRRZR
	oqJvj1jxAGBCWwyT1rMWe75veCjdY4NkR/Rv6WxHdIhPue89Y3YwTTo7FiuHsBcjTOOJGy3F917
	OPCnSSGTH7l/TtLceLK9OxOKbheVAccQ/THf7LNRvW1JE9Ziutu3kNGCWQXy44LKL7pCJoHHS2U
	+yMDDCvPPpeMhJNPrlFHY00HzeX+VwBOb3sfR285iGSiU2YKJ55vZH3AMF7p2eHfI86KlGJbCTq
	xFH7fMZmsF/rbsL/RvwUQKFq4juvUMGo=
X-Received: by 2002:a17:906:4550:b0:c4c:e713:d296 with SMTP id a640c23a62f3a-c513a893bebmr1842222566b.31.1795977920616;
        Sun, 29 Nov 2026 10:45:20 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:20 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 1/3] dt-bindings: embedded-controller: asus,tf201-ec-pad: Move TF701T EC into separate compatible
Date: Sun, 29 Nov 2026 20:44:52 +0200
Message-ID: <20261129184454.183355-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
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

The pad embedded controller of the TF701T has multimedia key handling
linked to it, while the P1801-T and TF600T controllers do not have this
feature. Give the TF701T EC its own compatible since it requires a
separate programming model.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/embedded-controller/asus,tf201-ec-pad.yaml         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml b/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
index 60b6375864aaf..e1ceda2c8c0c0 100644
--- a/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
+++ b/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
@@ -26,6 +26,7 @@ properties:
           - asus,tf201-ec-pad
           - asus,tf600t-ec-dock
           - asus,tf600t-ec-pad
+          - asus,tf701t-ec-pad
 
       - items:
           - enum:
@@ -53,7 +54,6 @@ properties:
       - items:
           - enum:
               - asus,p1801-t-ec-pad
-              - asus,tf701t-ec-pad
           - const: asus,tf600t-ec-pad
 
   reg:
-- 
2.53.0

