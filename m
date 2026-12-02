Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206264;
	b=KwCSXp9CTgqBcO2dFMDwEGjI+oCzqVttxUloEbujJHaV50FLErB8Ielrt5fk7H4d2MRg
	 +SkacSJwShAuJ8JoJvRAHi/+FbKGRwvkuTXGU0s3SAnYvcQZE8PvTWMzJslYoSdmJw623
	 xrqZzV8puAzmdtmQPYJ9BySjfUSY18HNBb3+baHMLl+9IDdfLNoKZmyEGJ7/hug9LcKWp
	 KKH0cxoAA7Tf5dsTGZ/kqYI0gH1z9Bv1+gbmTz9SMiqMVzJsm+wxsQ/JBEZUpsNdOmvXJ
	 EVKWzgDpzno7Z8FN9bJHi/ZvTc5XR64EyBQqkxwjm2sF7m3pRSONNGUy3GV2IVVvM/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
	b=sBKQWzhVM7/g9w0X1f7QM1XbowARMOQlP5yNoyZY55TOgUxRcx/NlXc9TFvJ+qz/cd9W
	 rAV3BdwSWdLdDhAIHBuBqmXZ5hE09ZG2WImZ04VLFgxIzf9a6MDLxvJI4cwec2f58Glw9
	 EbI/M6uvpXBAvQWV3X2pe7EApYTdwS8DnQRCC6TpEIBR75BO6ayow3QofIGBhYpr9g6RO
	 otteNbHHTYxHsdIfrWydbG6fyyitfKf4Biakul8Pr7AUNpqhDtQ4uQiBiRUVFRVkRupTA
	 PER3jl+pML4i83OLLdm+wlN4Iu4sKzu+ywn4qk6IOYw9pbv1QDmpmVZPXo10FNEaCKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpbd3QTu;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567F160A3816
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 567F160A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpbd3QTu
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2481858f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206263; x=1796811063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=Rpbd3QTuJBr9Zeofq6wyMZ4PE9KDslQHqgNX/cKRSGjV3gvKouTaKjyspzl/T3jwSX
         3OXJ6SfCyrQXXMTNcdS1SETGHZXZqjfO6b/ULcLAh6cFzKQKXoDfy825YIKGzI7PZbM6
         f8T0qXrfhF76DtVOFLjXLpYPw9QeMpJMJmMlE9lFNrXNNYiDd5PS6ne+feu/ExVdWFbw
         zRl2FRw7GyWyomJahLwd7VBwKQ95fkoqLP0YbRPOwqteF767qskWIEIZHEZJHWPgR9o4
         ZoZuztH80P/bgsE349NDftwsRoodwp1VvwPALAzscVQa6Q+WhzPgoG4RvUyvojOxh9YY
         r1DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206263; x=1796811063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=U71ub3dx+Cql9jy2zc7iJE8CCWiBtt3mmTr3i6P5q9ecCncxpXwDdq5zllVrtaAdNe
         qav+mU9YYyGCrtdv4VW49sSANNJz/q+WwDzCAk/Ld8QLHLVeBbBLt7f4c4s4HET6VxJQ
         ehn24TLNlERDec4U1OIAml67OX3ixu/ik419jxsX7603uGTbKMa52aIIjKx+anAHVq2K
         AL1+3btFGgMBaJexgxBVN2gwfNjyoXAqzpuTkXTmnF8Lb4cI1IYxJltTjEVjIzVx+gxA
         8WsL+QeFGUL9VnaiYjUtxAZHWxOoVgwx0DQuJCynAIGtfAM+2NX1Jjw4iWD9QVLW1JL2
         6s1w==
X-Forwarded-Encrypted: i=1; AL+hErHfXdiMnSxkpahEI8V7DJ+U7QI0aw2M/naGc4Q9J9gWovEf+5sFLczgAvQKATYdpu0QnlMUdcCeMVYF@vger.kernel.org
X-Gm-Message-State: APuU4Z8nPJL77z8446UoD0y5hW/O7PAtGXyZZhiv+YosCP1rdEXXTiRr
	szt03/NdGk9r9t3aq2+CvY/QEp4nts8yrRZKnZYgqkLXczksaMwKQixl
X-Gm-Gg: AZFdTZfU+yGZtugPCLkauQSGjbs9/7onpz66md7LmUsYcDS3LAbaQwWkzUnR00noJ4T
	yRMLhedYJ3i76phTYhXUiWbnw3nbXfmKum+WgM0dBczOiOmlm0Hjhl/2OIh9SMOktF3A0xNMWTh
	KrTMjwkGO7JU79PukBQJMz2vmgB4Y9rvsuCElaDZX/2+ST1U0Da2te+xNfItUj7scuem2VnvDyR
	OdOBbYjhfqvvJd1c0BPgpGI8U8EWwjZLBJvNP9aSyivZCzZC2TdbbAWdPYlQduTbL1KyAbF6g5v
	S7u+cwPk4eZxE524SxUKPA+fcMcR6f1HX9sBfhzE2zBp7VUxyt7ia/F0OVTCEhprdilT4k8QFfc
	iPIXcWk/YO6z3fO//Ygf9/qTcF1cu9Y2rXOa4fFCP8r6OcMEMYBZxttliA5GYH3nv229Nmo2BZj
	yYr2RxnSFs+YSuBz+ZSzicquzlWDm3L9wV/Triog4HLcwkeI+7d+PBb0WJ4+TZBNr3r0oj0GGxO
	c6LzmpoAjbxSP844othOMsbPjtqECcEeGVA6O3klFq21urAawDlATn906n5N3Como7ECbENpvbf
	69imnIeIWwdMZbtmcCuPufbTDM1enMooe3zb9aysp8gNmw==
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr798636615e9.28.1796206262628;
        Wed, 02 Dec 2026 02:11:02 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:01 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on unregister
Date: Wed,  2 Dec 2026 11:10:32 +0100
Message-ID: <20261202101036.116145-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

meson_unregister_algs() left algs[i].mc set after unregistering.  As the
algorithm templates are static, a later (re-)probe that fails partway
through meson_register_algs() could unregister entries that were never
registered, hitting a WARN_ON() in crypto_unregister_alg().  Clear
algs[i].mc once the algorithm is unregistered.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index d11319425d5f..a464a8b76211 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -212,6 +212,7 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 			crypto_engine_unregister_ahash(&algs[i].alg.ahash);
 			break;
 		}
+		algs[i].mc = NULL;
 	}
 }
 
-- 
2.47.3

