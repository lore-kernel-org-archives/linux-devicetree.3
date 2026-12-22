Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966238;
	b=2S3SyLyjGRIbDvPeYlZ0ZFFlKVYs2u6lBDMe0vtJsSCvkyNmFyV+bKlJRegQNZX7OtQm
	 BkQMna9zFKSA9efDD0yqflxquF/KpdFAL2dx/9QIxKViv/wAgnGYbKpufomAm3MH3GGq1
	 jSVNF3wX+b8W/Hmojczh+0RfkzvvR+nwEsfpBiosFJTp5CfJ+We/RB/5dQIdrIx0Yfq8w
	 tcGhvIsJuwdV7BU7+ivoPfpqADkKq0YJ06yZo0GHph46kiItNqiq/x0yNB/vWC45BSZXV
	 vg6K2ODn1BVh4WBC7V8z6Iz68AR3QHpdYW2Ryicy3rlWxuEOWcvX9vfLGlCksERClvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
	b=5EB4K2TJeJnVZrZ1knrvy2jSrT3ZNAAEnNMqJkicSPhkQSkPq9FNytuvXgbi01HNscYX
	 8YbzLQ2B4n7mbWuB+G7Wlv61HRpHgA8VfWRGcvuHIWQENgUMN3+qoseRmszLd53RUaxbS
	 mhl4pldmV9J2XjXE4KFjnLsdDtpyvuDQIGenQf8OWaiV3F/5MwqchnLKdlMMbh80A2KaH
	 zBWMKzg0DWTCWHF/wikAk8wpmsCWT5jqxIMVVIA4Whvnaa3EQAabt5R+cJR0Xv6OrnUJr
	 n7MkzZBBzfaMWHRfzrbN/RTvdOYXlK0/Pu9ckkFmUbD07RzTbDs4/2xo+Oi6Hn0ayxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="G/UOy1mo";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE184606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE184606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G/UOy1mo
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1221313a12.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966236; x=1798571036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
        b=G/UOy1moiIfuJqeIa1IOX/ynnzfczZb/oBnptIrN1GUDeDTIcuERGETkwTwe5x+5mv
         wnDtPfwFxfcdK5YBP/t4oqoMVtpS6qk6gwoIaIwkZtBKFTyEL6kStcAepYmVZtVJLLq4
         WelMQuT8LXwWKyi5N8pHHUnq2Ucdm1XTDzx4gCC1XEX68+LZVGw92upVdiGFGl98OlLd
         WbV7GiKQdxlk56pPKoE57d7H2NnvcAJHrFq1eu5m6Dwlku5nu86GWZ7HnpjAE6WXxa/I
         VnVZ0TO/dlkAdX/f6HG/WVE5aZ/zM4TFR6mf1esDPxLdujHP/S+j2UhGdSKqI9ZhBTKW
         6FBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966236; x=1798571036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
        b=rioe04iPcW6nD8o+tUyUof/DFTlxYncYrhVYWOZPDBNeXWcmzRZIBrZgkN4pcqZFMe
         dLalv07vlVj9NnDABfRFkWQ0+ajhTr9w4ZVWsHvTb0KKocNGBt57FE+8loG7ynAS8o8h
         F32Lpk6zBhLoJkqrLjr0Jt9aQeEasQwzPVXR/vgH0ER7OBgk0Ygnc2cNzHbhVYcT4gAB
         EowLxNTpNb7hEpU8x7WwRvvrBNWkQH+238EwmtzTjXCB2cZa+ufn5PQstdw49/n9Nhno
         VGExzIQqtbqlQiPE/dT1GgZ8zLbN6blye3OXuQXhavA2ow/U5FyXHr2vJE/pS90Fl7Rn
         C6kg==
X-Forwarded-Encrypted: i=1; AL+hErGolarI/BgZANe7Wh791MPot20sRjNezEP1GFlWpwBiJ0MuGPxMk0UPEMLPeYMxjb8jLO4lHy3X84C4@vger.kernel.org
X-Gm-Message-State: AB4q+uEq5lj5nOixi/uNv8lDjWMFN92G1rtnvnZeLRz4e0RlFkh9p6Nw
	s5h8KitqCS7Ct3r1BsCEcjSg1lD6FYZG/xo1umjwrWk+J985bqe9FBSqM/wttyzWvQ==
X-Gm-Gg: AZFdTZfTRM4iFTC39iL+M8e3lj1fL2ZBF5MKhc86gyBGSevSNeQ5/NossTnjvWrXyyS
	tgIGlhd1DbBS3RxeeIppNXsDX0bzA96hqUWg/gu8enihteeb1JFu7nqzzzY6tpm89nXAb9pEEmM
	H0MMoZIEjkV4RdSPxFtxRpWPK8pUgXiM/oF6SpDISwUrcqYmhfZNs9HlkVR0SU01rW7qlwruZPI
	/3RYD1uM1iIHYSmdk+3efiXW4ftokD/yUO4tXfk1ZRbUngpogFVcmzhD66jBECgDrcUBLbY+tfw
	8JqG8yyJj/9vb6an/td1HFgKwv/VbYTawY9z5oUHaCkCVqtxa+sRvzZwc5gTfgMzjdGOTb1QxsA
	oXUSfwkWlRrt/5thgpxhHTO7yrpzaUQpMRQeKAn/oLFVDvsX18FGcjncZ8lpfLEuRqLuOOdcDjO
	lYvrTIVGZ7U/e9ATRvatMhwnw9hsxY1doKP5Wp4bSG2TQtUyNG1OcKbI6ATgrm/3k+nZGEQNAnX
	yLxD4/IBwbmsJoz+LRWuhUw/WJCvE5XCJXmXiEMV6TQpbRtHwwpJO32sx4puoiQwowwWeuzCGU+
	7U0u0Lrjtlgx6Gw1niZByBuOYP2GDvDBK8Tg+WeDiToaZ57j2tlMmZ4bhiRPmIyw+LvgWGErYiw
	+UocuPd6/74+zB4hI0IcAIJyoaIxlaiFk4tn3R/wFVxcBIt5x1HPv/pN+KvARAbRi3UL2YJATbB
	rnKQc86YfKtMjzRReEkWFPQIJKkorberzoiLDHtCyEasKhMvBzV30dB2uZCFQ4eKS8cmS8dvJ3b
	76lPOF3q+C9saBRMfmjYY1P/jREQhDGc4jmsV36HcHFFVLRSWBiS//xXKiy2hbuZrodmvkG/jHE
	LKE+guv+oHJ5QH+TK4yOpKV61g2sSv0=
X-Received: by 2002:a05:6402:4287:b0:6c8:7d56:a0dd with SMTP id 4fb4d7f45d1cf-6d2ff8cab24mr1820622a12.19.1797966235533;
        Tue, 22 Dec 2026 11:03:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm966197a12.12.2026.12.22.11.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: leds: Allow the mac80211 assoc, radio and tpt triggers
Date: Tue, 22 Dec 2026 20:03:52 +0100
Message-ID: <20261222190352.3196531-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

mac80211 registers an assoc, a radio and a tpt trigger for each PHY next
to rx and tx, but the binding accepts only the last two. dtbs_check
rejects phy0tpt and phy1tpt on the ALFA Network AP120C-AC, phy0tpt on
the Check Point L-50 and phy0assoc on the BeagleBone Blue.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on these three boards reports the triggers four times without
this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/leds/common.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/leds/common.yaml b/Documentation/devicetree/bindings/leds/common.yaml
index 2502e6f221f85..0234af45f86eb 100644
--- a/Documentation/devicetree/bindings/leds/common.yaml
+++ b/Documentation/devicetree/bindings/leds/common.yaml
@@ -146,8 +146,8 @@ properties:
       - pattern: "^hci[0-9]+-power$"
         # LED is triggered by SD/MMC activity
       - pattern: "^mmc[0-9]+$"
-        # LED is triggered by WLAN activity
-      - pattern: "^phy[0-9]+(rx|tx)$"
+        # LED is triggered by WLAN activity, association or radio state
+      - pattern: "^phy[0-9]+(assoc|radio|rx|tpt|tx)$"
 
   led-pattern:
     description: |

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.53.0

