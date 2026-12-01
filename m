Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113771;
	b=iEbRflSQScCI/ZNq45X8+cYnHXQh7Fp+jfzHXfbhf++lLZurKsvaaMs/Ie4Y6pjCID3s
	 b+ozEfuXZEljIwtlMGrWnRloO1U4TtS5vr47xn1VNN+KMlVu4itEHnUOy4KLIs3lV+3r7
	 pYzZj6yiTX5/mFkR0x9Debz0ejZLA/CJBMwaagGHDD+pL/OVCBVAhbyyXmjlcJ4td3okx
	 iwdoTcLjjMl3txror7qHXtt8ltyj2FgX5JgjZHZQWo0M809+syH1s31F0j/SCqc3dHChs
	 jSWcY1rjcZ5s9iCRcn2XXaRWZRdRSHaDW1MkLSRrHiwPAexTja31oBSDg6mdWBGiofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
	b=jzOvi24gCMw1alPeXRwkMTuwQ4yq2SCVOET7u8T8N6BYmh10Res3F1WAUE7NZV8lPzuQ
	 9vr+4IXrcLfJDPOyPrOJ4wUhQ0lU9Lt1BGSzsPvTGjA1jHwuz32Xr6k+hj2v9nwi4ESNW
	 5Z7WRJC67AIQS3bcDoQsNKz/jq3yyiOpwJn5Oc0CCdfaFTdEexRj7XLjSiQ+AxXuimd0p
	 GsunDIBwlV7/Zw+/1JYva6peuKmWBw8kVEmzTPzzYE2BVEnygQw8078B3+fPT2wU3k7XK
	 zEiIk/Pbc0L+jNNMIEJGdkXkaFn1qdyykFoYhqA+fgoWH0DqVbIbABzEzt9F1BGRkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJQktBDC;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA22D606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA22D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJQktBDC
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso5411446a91.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113770; x=1796718570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
        b=qJQktBDCu1Bi9Px9P4NOTAdpgMcRkEcw0rtHIQ9LNBFOh59iKB3TlgkMpoQlPsZLMV
         aUp0aCL0IJvYAuy33Wdy+HEgWse7/e5wO31RYfysY458EKjyM2Cg6gyJtnYdJres/TSd
         +ANLZ8H1gjI7cwx1GMMrMcMlqye6OfPz5U4CxoASWaqb57vBb9ODN7CL7hQoMiMOeKz2
         De1bTa4LwuOJ9wAqoo9wAF+58/p4bQERmJ7SPYnMyOVFpZsQm0okj7b4I1Fuj2Q21AoK
         saJJRjZdgtUWr5Etyf0jdYl4E8epTBVXYfMvar9Vv/Y6dKaBsXDSWfbQCKlq55/3BETh
         tSkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113770; x=1796718570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
        b=icvPms7+RrUldH/82zJRaS0PcC1ykSGk+T2+aNJiTgvObDm+cXumJNq1gXkOHSqUef
         8XG+Q1GVlE76ibmTHvx+5S+NE0zIbzeJXhUGmz0sJK4/WiFQCTGvci351AkdD2sr4azv
         ZnMfrRb8KSvS12SZBL+VsI4AYyL9bg76XGeLV2dp0LTjT8CgasSmJY9qzFD3IkTMhNCc
         rpbiKZSDNUVmGgBImcCB/KPhvjbuEEHK6VBEZRPAfpQ18pXwdZtA1HJyZYjN2zoxAJ8E
         zd/y5ez4xfGUawYEEhjWEc6XVErAevrBjUKXThbZJnk4qt7qyEIEm50Lz7FOdsyLHrtw
         KGXw==
X-Forwarded-Encrypted: i=1; AL+hErEWK7SMkIckCdMydH/dY7uOhKlWUV9/olT9nYNn1jGXZeuVb26+JF/I7QniG3bNTqgKmakkLJMtunN0@vger.kernel.org
X-Gm-Message-State: APuU4Z97mPxsSQPBnnHhljxAvzjYkmVX+vcMrkbh5f/qD0nDkeaLSZP+
	VbLyaG6Ma+T0KohsbZkscAGDacudzmjzCkSmm8wyDHnSDM8s3cTS5t4gb50Ci3a8BQ==
X-Gm-Gg: AZFdTZeIhRiqK7fIhGvvzU2ldicWoOI7JWQ9ST31z8Ky0scOX8Xu0VWONoOjSatNvvx
	7+quCg9sjoWhme4w9/uYu5EKuAe57aympWvIn1+Q7qCS45Yc6+63oW5/zvFvaiynu7SqH8RPwOo
	4eQEANHoyr/LdTu9u582KDv5NuetmxEIIyMzWS6Gm2Yzu8ana+00jEmFIQHNsHTPE4D/qAw3HDX
	ML5D8pCCiQXwad6N6NnRFijR0byj4PSzInsxt8Km2Mg3O6z17z/KICKxsLQGcnclVxCaRSObpOR
	1xBxF3JeTx8iDdX9Sjbse9KZG0Mn0yofXpMatlrwKP/Bug/ST529PNyWTUd6B7QyswajMtKFIne
	MTSp/eEzDOv0zNrBL6i93r538FRf11wcsV1ES4za4gKSTKwOhMR9Bo/o17TnMWl7GZIbQvaX1lp
	mUdVO6WNmqLaqEDuzgL+JqHB+PZRApzQpPEb8Cns9vZIS86vB6Akzs87yBDsSQ/dWrn5bmxaOiz
	iXTRHt0lMXshnA9QOhb4ONYuMZJ+eF1TP3pWZOCVbEshzYLPoF7sKPkXjSMlj4ZOA6OR0yFojUT
	/7JMi3vxnU32Kdl+9Tqkvun6VrFG6TFZO48XwQP57nYsq2Bemg1uUgZj07WV2sH9N5B+lUvEa6j
	xlIddETQzfJ3O6yngQ0g=
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b4f983e5f7mr14789306a91.5.1796113769970;
        Tue, 01 Dec 2026 00:29:29 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:29 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Tue,  1 Dec 2026 15:29:21 +0700
Message-ID: <cover.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml       | 10 ++++++++++
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 17 +++++++++++++++++
 2 files changed, 27 insertions(+)


base-commit: d35a725a7c96504f7deece4dfaa83bee6a98fe0e
-- 
2.56.1

