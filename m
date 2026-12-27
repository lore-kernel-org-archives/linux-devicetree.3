Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383123;
	b=k+GDMLqqj1EVvaotEqAIVE4CmHkC+qtfPD3FEGH2CyANwYowuvDV7nfbq4Jk876fvgcu
	 aeFbFjXtSJi/HXtgXCI+vQIG7wUDlcDqb2vu8pr1AOeY2MCLu0+R7oB+L8xWyzmaT4YYq
	 KjSWSsKlTc8XfXuT1MywQPFBMA+4UfUjo0EYb3ElyEmS8WnaDdS5YWijKQUYdnqS8h2xu
	 9q/MYP1lWZbhx9pdi4k1iSxHo/cPnc6fjD7qtpUF2nL5kuNpg8p+uy5dIVRoJZcxewJRS
	 yiQdP0aw71LRMojMgVfYRFeo2e2XhWByn/sRSXh/zSIaERGvuccHNOjAK8ank91XDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SnukBoyoiFKE3YGTBIzvNZj4e1f/ISFh+wT8yQZMQJc=;
	b=WmlNO2hoka5fs0TsJTKRB0tExJGsZaoGXEK3YuUSvpxuObGuMG3LwjBExqTHhlGdj9QH
	 FrCNqElGWogOoDLPhc8tOKeEwp6iV9ieyVkX2zI5wd/Tf0qQArUYA6uUPwbNVhpMLqSRa
	 CdjESMn3g9Oq5lOyC8+A5wvsnPWsBKtVTh4djk8nMgAO/75OIL4PE50Uc1jbyeJ3nqj6c
	 oItRWzW6Pl2vrdOiGQJmaibpc/8Dw+3Y7WuDO9VlMNWFMstRi4CQKdfvH7olUeuoUemb4
	 Qz7xSJVggoGGd0jlCeR7I4L46PBLpLDesjAzz0C/oq7f3vSLJSd54b/v1bostp6UvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6g7CLTK;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7944606A69A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7944606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6g7CLTK
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-924840cd914so39646506d6.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383122; x=1798987922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnukBoyoiFKE3YGTBIzvNZj4e1f/ISFh+wT8yQZMQJc=;
        b=A6g7CLTKMl1qzfWdl9u2fVRUSTK1rLpv5ybMDixEfbG1QOI7Np/HpoR6gwFRNqMCTo
         AWiY4OdDMLJCuMPEvhZglP8RzJUm2a/6lOorxMFkmG46FOntrfr+1tG7bximQdjr03sw
         TXJzPJGql+hbrLyM0bRZu0Limg89nh+s2j4mIM70NNbv6e4CehO8n5Y4r2oBPXJpB6XS
         FgXV6CQSpoTQHVGrBewJ2xmZtmaDe6PlkrsxG4muB08HQzLeFwX+MQO1lrmYPGcFTVUz
         zizMQCXj5DkJwtz4wEjVG4Vfn1wN0NGKQnN4vNIwz6pcA1c2rUJQ82QWYyha3Ea1lxZe
         HICA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383122; x=1798987922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SnukBoyoiFKE3YGTBIzvNZj4e1f/ISFh+wT8yQZMQJc=;
        b=VTcHHZew444WdUoAgK4C4LnZF8KUefoZcc85u26iRQ3R51a2KgxEyXPLG+XbM/ltVJ
         ei3wGwAJWEgLbevUuPOf/ddbqRXrxMMhoSI93woTlsE/YDMpzt4Fpw6nm3G6PrexHDma
         5KueT9Ew6e5RGaflHjnqL/zC8KXNDYncD+tuoP4FTIGCO2ZMldS0RoXJH0LZGqOUZktJ
         k3qZFB5oVW0/oKAmqU8GhAHmwxnW3bsfDYq899s8nn9yBOqvPcq6cLjir+tNVFeEWAnW
         dcb5uJrii0uWZD33YdTOEc5ehYiOcu9pjt5mE5sQR89HJ3ya/vpKkOSVH6tPArjlTRC5
         rkrA==
X-Gm-Message-State: AB4q+uHfTB1m0QG9EDQRJKAZEzs9N8HUtA7vvUMhJq5cQ2DP9ReEjV5J
	A6YS5AcbF2vhlsKZNuBkK0rAi5gf948yEYeAkh5EByG/YchIMriOuqZ0
X-Gm-Gg: AZFdTZdSMFsddWNZUdxJKKGenKgzgE4n//L2nxGTRfy7zqN017lJXnt4jWhIMqDTZGZ
	RD0txPkD6qv2FX+LfAYiy1vgfVg3z6vYMnbMwocmha2E1OVJJAF86Vx39t81DgZBD0c/AScDdtb
	ISes9tjKrkuboL8/uWSwBxmGS3kFXVetJ8QqP9SWI+3lKlQobM3jcn1nrbrznC0S0jrRjBv+MRK
	hN+IjKw/3j9juKBEOWgIJJjDl7wLVGiiINNjuAhvxyq/4xFj+UCrZkdo2t/vcdvBCAqNmCzuLzt
	GWA+zjbDm1eul5mPxNJXBAmGMOFSDCBdCGZ/Lmzk9MahdVfcFSXYDTaM1jvw42ru0Lj+wlp+p9e
	HICDy2G/whrFftNipzU058dA8X6H+ynLx2M5IWHBu5Ok+II5M1MbxWXvcwnHzQCFoI8hHR/+bum
	rUNRWKqDopo4KVT9/hgC5utW/lmxEOjf8ZmZm5thCoUJFLrlrJ+VnX97wuNNf2TRIyX/QhIcKLI
	9JdDGxPI51e80fwyIrciMAvvvHMExzXEVhWRNK1iRwOdpwmeOQLdf+C7PUjlnuUbuAB6h1oeG5V
	GvpeJM2DX/qGKqeLFVVldkBdRBwjNn6UyZd4MH1myVr/2W+ibzTPBLtDjz7ifGvmN9q0ug0i5yQ
	XaYbtshWGb43E9bm+jmZOQtqPTylFzW27/EYlxHGZ2vNDMH4+jGI=
X-Received: by 2002:a05:6214:1c4e:b0:924:98f4:da53 with SMTP id 6a1803df08f44-9249fb6d80emr322075856d6.2.1798383122004;
        Sun, 27 Dec 2026 06:52:02 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.52.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:52:01 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 5/6] of: unittest: Do not add the files of __symbols__ properties twice
Date: Sun, 27 Dec 2026 09:51:54 -0500
Message-ID: <20261227145155.70808-6-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

of_unittest_overlay_high_level() calls __of_add_property() and then
__of_add_property_sysfs() for each property that it copies to
__symbols__. Since commit fab610be30db ("of: Refactor node and property
manipulation function locking") __of_add_property() adds the sysfs file
itself. The second call finds the name taken and creates a second file
for the same property:

  Duplicate name in __symbols__, renamed to "hvac_1#1"

It also overwrites the pointer to the name of the first file, which is
never freed. kmemleak reports 8 such names after the unittest.

Remove the second call.

Fixes: fab610be30db ("of: Refactor node and property manipulation function locking")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/unittest.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index 3435c02db..b552a95fd 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -4190,11 +4190,6 @@ static __init void of_unittest_overlay_high_level(void)
 					 prop->name);
 				goto err_unlock;
 			}
-			if (__of_add_property_sysfs(of_symbols, new_prop)) {
-				unittest(0, "unable to add property '%s' in overlay_base node __symbols__ to sysfs",
-					 prop->name);
-				goto err_unlock;
-			}
 		}
 	}
 
-- 
2.47.3

