Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207679;
	b=LfXVDBNkH8MMJ+3i5nUG9QMc2v/W9iXRrdxqUWUuwVKULsgoptvd0/vaNj74SxXS/fOE
	 qx8eM0++bM1TaWfvE0yn2swkobR7VI5URvhgu32f7uxS5Ri8jA4IgYTERohRryuiLbvwZ
	 qOip7sVExpX7DBG4d2cAob43rdd9MHJCEBU9b7CNjDz4Oy+FU2FN41jKuEvYT/RIfERMV
	 FxK+Ma27WxTspnmiIlx7+Pw+fNm9SjJKP1QHqjCtBknjyQ9chSW8q+SsUfFny61SQ4puo
	 1KwmIjm+U6dDvMKcM3KUX/Rad28au+m22laQ5OInrDZ4GzWZS26XPf9WWQhH8DV+A+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
	b=aegagTBBS1AHs+JdIHZdfPJSzBum3TfVrwks28F4fL4RI6OhhXd0SZq1FUT/l/AQHw0M
	 DMVrnUx7FHh7XdABPc/o7ONF0eEGzoKSLKrgvEl4D5Fe8eFUfCWwav54NsMWcUK6oupxj
	 i6cI8TEGHTczSN7vxtxX5MmxVoP5FtIpT7qjgeH0VYaL8doI0kQYsKeD9WT0CmFV9pydO
	 Sm6kTzEIwdP25BD9WRoK92zRzJCdUkiH3bEPkXa/AkU57u7zo4Sjx1S8ALGbEaNYadvfw
	 PZZw28224CyWSNEL9h+3pXpkRy/g5gGMExZW0dC/W28pF9un/K9eZWgcMwK26y5RZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A772060A2600
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A772060A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so99825875e9.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207677; x=1796812477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=K2PjqQavhhkEk/9JLgDce0lNPtPVc9qQEcj5D6GXrP3+0nwgdYdoBRqULNlTeJ2V6r
         lYOY7MtKDfVeI5tVTJfXJi1OSMFpzdbyUgn6NckY4ultHLugAAys9bTzpKzEg9bdKSgM
         FY9lwOeD2dAQSjUE/gItcZKRmt8XZcp/NAKHs/D4MCtSCZixp0dKFdPqSBi36wtEl4Op
         dB3Qi0TzNTxrRtekvF5hm7F4v0kvrlntOiG44n3JNxYADKU86VMoafPx6vPszrmDtf7g
         BECnnvV3jXrQXc5KxUQcqH7O8shsZ6vq4ApJl5POFeyyaIqGIBbrNQszUF2Z0aXhMrBy
         8k6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207677; x=1796812477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=bX/SxSXTwHXjcH8bW4n+0hxJPcth7oqSVZfVbnv5UwLVMONxfl6mcKFYaICXz/5KTP
         ckVg5wH9lMzdTct1RfIH6w8V+on+WWpANx8OxKoptN9cr0Fx3mgL4ogKiPvTmGgfzV/e
         D1wkZlcEfPKTD4N4BcCz4OMdAp5NMpvQibvcWNlm+fwwhx9VvTT+c7LkXJbPp4BFcu9b
         MM4C45qdjvsO0VG6e1KwU/g1CIJZ4TCU66AxBwlYMuabFGbbqH366ZNyC/P+tGIafvVo
         MdOXlcyMZ6nZNS4mUqzbfDAQY68FkbtU7oj1/xP9Ta0hGzmOd4eqGNLMOM7CZuO0pqzb
         ezEg==
X-Forwarded-Encrypted: i=1; AL+hErEUGcwXVR+X2tu2BcDhjL8jW0PnTfGoJDxTUT7FpKNWy7OweHX4v3KAeAF/hc82VnO6sg7Z2UtNW//U@vger.kernel.org
X-Gm-Message-State: APuU4Z/l8LrCNzAWKJFNWF0hJWwKl8Mn+qpt/BUGG6uTc0Dr75q7pPPL
	3/+jQThfVXV/5zAvOADUTKj9UO5MbnM48JyRWz+XdQ3B6ueHX5FaJBXK6cMyMFiHCtc=
X-Gm-Gg: AZFdTZeqTfQZlvP+xwArCNEP9L2EAzdaQXX8T8EKFKyIEG3ECjQq/stB4V9qnpETeFA
	wI5MZgUQaeqqda+DqG6hHUQLml7JX6lBY4PMfZ80602y+euVupsX6uafn8PuDEBc0MNOBLSZORr
	rMSzI7ic+D+dhC0Yk8H1ptBjOLH/HAmw50FGL0cRUEd8JYCn4GSsFsH88l0dqliQKAqReqQnZ/g
	IAiAzJBiZgXaKXvUAKu5oN1h8j88Bb/sONhaHdLoKsbYThF+4Ye+UReAEFv8pXGJKHoMfcrq7Hg
	rvdaiPzppQPtnAapj7ID2+RSXegprrphPLM/pHMQCo867j4ZNHZJZX825uFOQI/G5JJ+waIh1Vw
	cws9a495C9ySfJ88VOUbdw13pT2mtb3pMwJSxuSfztrI7FVuNIiOb1Tt/66oVPxxLTH5c2Z1kNL
	EqbEKSxWUfJoyOouJVnRK+wLIJk24lJkh4VLjw3Z/oaNU6I3fFFqFn9V+4g5ZbR5nyC52bBPTIx
	uv1ulxifTGUuAlrmyOzDHiB79Eypa1VuSl0H5CJV7QUrnjpm5orArhhrXDF+SPpd0nBDSZYpto1
	P7J5eznoKGbeen1YQwaQUlKIpii25yw9tVNKQ+86f7pzGWyHdh0JiewyuXi/l9vWyHbus+vCsaB
	hVn+LzT1/1ncECB8g52MY8v9H8W+76YRiRneSbD/xgxL6XcFbDc9hTKW8cfeM5T6Eqv8ziIBAJ1
	Ea5uLAcZzN5eyXNpdfrgEdWBUdRz9fELMjADovb+aJvSbwkubhAJZodpdkf0MhVeM9vVp3+va8K
	vmq+GRcnOgNoxs=
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr814485625e9.18.1796207676862;
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1713304525e9.14.2026.12.02.02.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Wed,  2 Dec 2026 11:34:25 +0100
Message-ID: <20261202103431.3727508-7-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.1

