Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899542;
	b=xCJjC4FctGJb8676jeCEhpKOAIRt1MT4rgYnCdvwDI7X7MJJUkG/+L3gf2iRhwcRIIv9
	 QB0OmwBiYHBLBdPDEEuh5WTNuKveqDEWrSK2ErHFMChXZm20vftjMcJh3Vic8f2FDFadt
	 V6rVbXWDh2MqzfSdH4r9TLh/Lp2eQw4NXi7stpO/mUo5BTMqZo/8FM9/zfdpRozAOlVWT
	 +Hva6l93Xyx0hvx00+U+ru0Z9NOEmAKJz5oMiS+E/AJEDNdnhhWMXnq/oV3FlaBxVb8pf
	 8liMC9rD+9Kam7TWe+9LKkePtAU0yYVc6DdB0+wXKl8rbFRNoBZrAogmSCFGU/ADXiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AY2JypTGEBn0xgQYhuvTsHR7iONDYdRUgf1CPLDDEvo=;
	b=qAdRfJnM9CCN0P0Ckiu6H0FYRVxGKBYqpGEIs7NCEZoZstSIN7jlvH40reoQPkXwE0pK
	 HEJPd3pJP80SBbTc7878dZlbnkKq6zDBJXehb97k91sehwl+7tvYgJeN2h+BcIS3Kb1c7
	 RWfRpaJqJAfK4vlo+AXSyKAInc1H09WymzNBTAa2fiNj0ybTSHhiCBVAqNuOSJ3+UWjFX
	 uCoWctn64PiNOlq7rABrib6ZONsSCafrlauIZtr+uS/vzJAxBmSCZQCVzQDEkrApptMib
	 ytTrmG6UVE93Jd4NO/nuH60k8yaY2DEBfAE+UdqcRlWFvSVSOE5ufZ3XClenv1V2c9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/TmZ0fL";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E13606A6A0
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E13606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/TmZ0fL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so22003754eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899540; x=1799504340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AY2JypTGEBn0xgQYhuvTsHR7iONDYdRUgf1CPLDDEvo=;
        b=Z/TmZ0fLFzGQb86slzYQ8pJDoSodHbkk1DGdXiAh+MKNTWu7lOdxUdibND7bHUPNGp
         oFy13FziMMFKcDXpjrq9QjdjKlAPzJIY5v1wgcvz+C29WVoBW9zGzwjhEKci3EYzjlLP
         RduiOlhF9MwUdu2ALiA4GfKVZdxIfDmqVqL08h6p5i7rbp40qEobdnrZ7hyZMA4DlD/1
         /BY+sDUojXf4yUKU2x6nO6utDcC1Ko39/YzLxUmmIX1LSXl0uYNflF3BRbJCt2xrQmG8
         kvxfszZQvGXaLywCuwwc18GzVMU6TB4Ecq/Z0TVpiKTYP5Me9BfV+HFcK9+UXZYwW8a0
         JTmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899540; x=1799504340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AY2JypTGEBn0xgQYhuvTsHR7iONDYdRUgf1CPLDDEvo=;
        b=Jr/N2EJ3KsRJyCDJdhV6hxGsWg7pw906TF8NCgsxY7CGLBCg+oep1N18Pql/gBrG9C
         PBgGee3088IKEt+XOfLY5ujYBOcTnuFmlj8jzeI8vFOWX0Xd2YEDKWBPNo4mBqUDUYP+
         F9Ml7T+hCSHsnwf4t1f/gndA8DG7YIZE6AHRWr+Fop99eNuXoAzgngnCFgHqBqQHLCjq
         n6D37qjY6zg/4aYHCxj+qScNHfqYwj+i1PiRgZ6gqcfbtO7QHwsuxq9/HWti8zCkSvd6
         bTQsqo2N9yDBET3zLfHuFUY1ZAO4gsyoWfr+809127w1sMwujdAgwChCXP6fOOVxB/h0
         DY/w==
X-Forwarded-Encrypted: i=1; AL+hErGQs5jM0ge7JGaCTwy8qAT7sJDZcoqywj3Z+A5MCIXR2LUdvwjGioTKf1Hp2rk1CXQ3slpj2cx65wG0@vger.kernel.org
X-Gm-Message-State: AB4q+uGa6ScAwWf7TAsJrBSKvhhVADYP5+kXm/Y7O9XDHHKao9TV54Mn
	V92i8jjfTW4OXVHRl8zTLZVbUpRs9FRvp43aGIoEB+D2yj4eFkrZSkoW
X-Gm-Gg: AZFdTZdZgc31XLw1On6WqOjQNUduNmtWrs3JlcjM99u8NoEKUV8QvmW/ADJqHna8gGC
	ecTcr3WYVlITY1gtM4AOVBLE3MZheiwmPzEhlMXH0R7ZVkvYsFk8SO6qyQeACgWANbyDMBcDOSN
	ngzV5/4z7e/UdUjrUwOtKvc7IKPwmAzs3HbWmQJDeMaO8t2xCQM7H0xsBfhNdpPeliGdHQftxB9
	obUZ6c9s8vanZRD4dUjcHMM3M4k4vEyQUFbJX2xTV8DnpgGaM0RjBWC1S4vp3sbMlj7AWouWe0+
	4lZrtaoWNl7hTSQws3+OjPVkVyuNILWRSy9ZRf1GDozXNoJm+WuY+/WApdTQbpvqEwk75Fv7RDn
	QABpskoAWcZwUI+CLLPF1008SbT3RygpnEH1Npihkyn7BC7nMkvqKUnEbt/dqLhIn00Isql+fAz
	DzTAF9nfWnJqSzac0k65uk0uOyncPzslTMGr6DlvT/RUrMmgILU6elaw91W66dPQRm5QdPDaTZe
	/uSdl8HfUT3NMIHp8ROhQ7SRWiytTr5pjfC0b376IUWsfV9eKX3HHwxzoFSKX+JEQZoFrCyxhIv
	yk1bFLISmDSHrVCHNZop+2HCucvri/UPPOmLxwcwVP7Zk1NS+0Nn1WcY41Riu2+0lFcXL0mw8DR
	vmG7fGXlWon/XsyvQOQ==
X-Received: by 2002:a05:693c:2d92:b0:38d:67fe:f53f with SMTP id 5a478bee46e88-38d67fef864mr19984304eec.25.1798899540390;
        Sat, 02 Jan 2027 06:19:00 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:19:00 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 3/4] dt-bindings: usb: fcs,fusb302: Add a supply for the sink path
Date: Sat,  2 Jan 2027 19:48:37 +0530
Message-ID: <20270102141828.202b095509efcde9@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

The FUSB302 has no output for the switch between VBUS and the system. On
boards where software controls that switch, the port controller has to know
it to turn it on and off as USB Power Delivery asks.

Add vbus-sink-supply next to vbus-supply, which is the switch for the other
direction.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/usb/fcs,fusb302.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml b/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
index b396ea0ab10c..887f66e7bd90 100644
--- a/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
+++ b/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
@@ -22,6 +22,10 @@ properties:
   vbus-supply:
     description: VBUS power supply
 
+  vbus-sink-supply:
+    description:
+      Switch between VBUS and the system, closed while the port sinks power.
+
   connector:
     type: object
     $ref: /schemas/connector/usb-connector.yaml#
-- 
2.98.0

