Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607245;
	b=LrrmZotNVxtiETERZISs4w4xRFIkVh9G2Qeso+k8gdR6CuvzHJPZYJ1bWxOMYwP1VY7p
	 QF5JnOZIfqs+ftEfG1+x4FOAN7kjhN00p1EcKcu1dLbM+qhDDoYTITIcbFklsfY5HeGdm
	 bRrjvBaCkuxCGPxsaaQ9iVeohur0CcwXzdCZWgxv+YfZk30EF2V68Un+eotXc+/718UUX
	 MAUrNmisZ0KcUSQJ5+MQV9I1GTK430Hwe1ffgwQd5UzjTdblts8BvUdtigg6xRGkIvFAs
	 nYtfxD34qDmX0LRVlbqU6dLVg6B70Ub4gUnZcX/se+luYZiUO3w3lPjuIRaQ2VyI/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=IWGQoIYAWciT78JNSbvpTmMMza/DafDaAhH6n9QXu02t6SKSIfKb/hJuoO28/3PZi0Mr
	 NyzYocoKUQnIrxrBAKICwOkqdcE9GHjlYWAZf8/S8ieObrF2+C2NvKl60Nh5PuQUUglvs
	 49Q/I+3x3+/vIT2gX/GgW52rzVLhnEv9WmMWTsgJTtpUzYxhjXJnMnI2FFn8VFQVJm9Rs
	 N6/uPJGxX7CpVn8TriQMS5jwYBb4/Kw3o0aAqEnvbTqnWIB/EiSDegOi7eG+pALwug/l7
	 urQqRpKsl6cCnTL0s4hLBSXBXtBQ/h0RbXLK+ANM6+B1NE8RNhg+iocCJlgyNoAKX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAc17tOX;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B379606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B379606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAc17tOX
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f56797e5c1so5610715ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607244; x=1798212044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=oAc17tOXVa20IN32foKTYHqxOKybaFdcTtMo/SGMRgU6rjR6zc0ZcLNFNCrWqdXqbL
         RQopLCKvio6HA+mBFdpKKUpncIhzFDf8kk735O6CRdsUY7MEHUWCL2Y9xTrv4fCKoq1C
         /1xW9fLYUeJItrYlha0/Qoi69P9yeW9rxe4JS69n83hyRnfEiy6W9rPrNMFCWVfInX7o
         838UzpOL9/J39KL+MF31AO21B9FQY+AkFOxFSvaeipTk9mh8T0xyU9X0MCddnGpM7uyr
         ym9fF17vXHGQkhY+4JmCRqydCZeeE7wmsDY7JCAxb28OXZTHHgzNO+hiaFGqacpBhgiw
         2fKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607244; x=1798212044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=O0EFXsPIDIvotXfLuM4WayPOILp/NVqverBfbhrB2T2q8/ynBjw4gqgADXYt+by+oF
         LL+saKNPWQ5EfW4TuWH9q/3zbtcaTWHcn3+A9QR0t5SekOtednu5FjOBhJ6NzN1wa29A
         wTI4DJ5jrRHBRuLtyKki4KnnaYc239s/EpU3hG6H3ocbapWy+xroUlsZz51I7poUlXDP
         GSrC4My6/B97Ue9P3EfduJvfcCym5x8ob3eoLm4G3HaY0YrUPdpnZK8/FFAWqI2PkgAz
         aRKhjxuVmoMZ4CTVQdmrfSdo1NQYMXYIg8Vc4oHd2f5w1c2zHDNhPQD2Wq2EPylhzU9/
         IEBg==
X-Forwarded-Encrypted: i=1; AL+hErG9v0Q/C6MJfLlEmFjeVZ95Rq3/aeiG8ScL//mfi237GrXMkKjDRMxCizce0wEGVJZ7myTBhhB5qRod@vger.kernel.org
X-Gm-Message-State: AB4q+uGTcXZrB4crhdooV37pd4GRgSXmP0wEm2S5ePNbcUJLogNxoJB3
	n3eASqkDICkLOTBCUZ3jEqSIZuCzAnQnNbe2EXdbSUG6+uatOOYKmpCN
X-Gm-Gg: AZFdTZepDyyLT2eL6SFTDyNYX09589UVTpiPPvI9o98JqBcybaVzjUProgSmsxm3/7t
	Gzmq1dQs2jy6lgME/jj1VIVNTgo930UG4mqUH8tAQbzx+m1wEHn3FySbKGFpSOFMIUz3hidM1eh
	vp8YJChdQHbIZhnCkikIbWXn7UI/ge3+3aW+PpA+Qw3qM5ibZLU8/ZB9iyTxiK0pfU63pgV+1NX
	Jsvvnqxk2i58wIDkcH1T5PBqWLbdwIqlX4cwoyf2LZNB8n+CeQcdhw2ERgigr217wZIVPb1w9gZ
	lSTKCcNltdY5+PUyxvvtOIwH3ZDIp5Jfynci8SH5KTMbFsoDaX0WrtwpY4++9Pv/2y0x57yy6SL
	jKo7MJ4Ffy0azHeUcyLwppnckNTQFwcFVPPap35YzX+F/IOB3q7sTUJeTelY4zTFFSGkFionUhJ
	TbA7iMaW3l0lWqYtNP3zvtGg5X0LGBUg/izowBgtbrJQwzjFBM9VUV5/fOOfsDBouKQHlO+5QcJ
	RSS7Wf0irNZoMx/yImz38q4Mh+/t6Z9znFzBauQsUMKjl4pEqVvMetm0I5A7gArpRaABi1wqBT2
	zvgoGZv8MOvRoQYOE0YaT9jX8IkqdcxgR5Ik4dM/UvjGyEpvPa65II1De02U8GkQJYaDTskKia0
	ffo1CWaHzDb/pSrfU2zHzvxLfmUqw5DQGFwbDcqEaoFMsxUI7Lr8EiGpJZIQh+Zt0FeK41ezzfM
	8=
X-Received: by 2002:a17:903:2304:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f548b4e0cdmr55291255ad.15.1797607243503;
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Fri, 18 Dec 2026 23:20:15 +0800
Message-ID: <20261218152022.13561-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
