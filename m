Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007699;
	b=fX+1f2I+tbX22WNXEnQzVUs1CdyyKEt5y+JiDd/8xo7t7Pf4M5i/AouxQA1Raz2WSRdr
	 x40cjdjI/1YnyG9OmxE245kwjD5UBT3pRQiemeNkBOAugwZ6g7sc78hkgvQLuL43o6w1d
	 z6XiE2J1EFnAve9qRMAVsudhUuc60Myq25cOj1dMk9FhLtJoSZmM4yeC0QyKdNw8oTl+3
	 FlluEaOs333QtzCpv9kA/Z+vsgvuD0omII8BYKr+7gEfC2XyNTSBwUcOijsvBcYwPYc+D
	 qaHRQrUpixrQqv/RilfzBZ1Rrp6WabZnSyqmTLgQNMjXqUUeffp2uQQLdfp/hgvd2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
	b=oL7vefqQS2+5XzMEpfsRNbITy+Pa1QWYigi171nDswtWXnzX/LT1kBTTRLs3vCrRNRer
	 B4cg86A4UtPAZ16gjp1OD65rDI5J/FhilyTZKumda+YRPbx6mDJsJnVTEJ+fXqLfFsgBt
	 LaXt16TMJ5vqhUbF5U5MKD5TekMhNyEn8kGPNaapfnoA/hTzVxdeT4Svc0Xpg+2icBDmN
	 iUd+1TfmyElKtf1WeJFo2bLogfvBXf53TicilZlfvg7VPzMWcP5KIe8Na850R0rHRVk5C
	 g969W42u04GavlVsnYj9aidPvn69EfChzQ+OX/Mbo1krHLtcJQdP++NKrGvicALVdew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B017606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B017606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1381259a12.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007697; x=1797612497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=KAYpOvTqCt/fNCLniH+hlYvRMg3W8b3dCXIqBRl74S3YuO6J94jftQ2gBmMlNajnC4
         CS0l0u0/gkkkoEzDaLzaJMDwtx0bsEc/zN5Gbot5apOm7B/oQ5BVW7bbWTjkLCSuIEra
         eZAjVBTxSD2ijVFK6Al/J7kA1GO23rtsATwpvCSrsf9HCrtM5zc+E67rtO038AAb9eYr
         opglfrmMoSZupBRPzgT9gXbQgGE7CCoVOE7shpZMqJBWV0VB8NWAKwSHMoriMcJN0Cb+
         v+JjHiXcBkMOvDzBLCmeP11tP/ZvWO+8a15yqU7BKt0DIKDlaIKKoMhRp/hhBCxyNf3K
         xsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007697; x=1797612497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=0f+tRfY6Xe9kbBfE8uP3SH36r0J6nmsNBqCMIS44y1KpXEiTjgMw3IpzlrK/l1v6jI
         fYPMdWh83ugj79Nj0SOaTAVE/R52KBqztrkxHKTfOepefAo15orG//AGuDj8XQFvJH5G
         tVZ8ZzdouJGG63sFwF4du65RkXLbeLH9uxwTnNtvPkSyVzQvO4y4SaaeWfviO1BwV5Af
         oVBrR23mo5YoHuGa6qdCfZzGStiNS/JWlGBjxvDWleO87ARMbeWpUKNr7MVEphNA29+1
         PEjtEBI+HilP1vewTF2uER3/bTbbeDD4pr7whVg4yr4MnJNmcS6eO8gVSe6zHkNxHl9f
         +A6A==
X-Forwarded-Encrypted: i=1; AL+hErFaJ2OYo820hzaDRSjp/rPwCaXZ8/IH6hE7vVYomkARrfUwwYwHpqrNWqwqAd3CdpTKkwWYWwpcqPr6@vger.kernel.org
X-Gm-Message-State: AB4q+uGWnE1ihrM/+VEb7cBanDdyT3YejZvqenAzptYcor1mnY22v/sA
	IzT1owC5HuoA3TYdjej8prAkhGcfVba4ldBuDJcPllYbcOXKHwyEoyt0
X-Gm-Gg: AZFdTZc87+/WBy+SKAcw66QP+PbNHen/E8Z8qbUZ1NX0/QZQYuEcnTRbni7TxaRBBhk
	Nrrh1ofNWmZkIymauZMWS4yiGpzWOQgz/BdntIziwDTbo/1EM6HvpFEcJDURnj7IqKGG8Zvn48X
	+BH0xrOZzxDBeM/iErnsrFWUfDpP5TW+NDr0TUpAPchrOdcelf/8nIRX7rE/BP0BM5Dohas5Xnh
	VHLpqSSd4oropkTE+BjV6SmEWMKi6TwfNs2PzAfCKH4AeybN1F5cShizVKQVWNGdi1VgtMiwjU1
	v19cctRmE2Qzus5gkKXTR8PT2YEwSjWRE8QNjl2xgZOAjNKlZfZAxILFrz7EsB5JEJaWhKzsegk
	9fDqKavSBq2il/Uouj4gw/Ou4x0TRuR6N3liEgcGz68N87VZQSCx/BKvC5MkW/Tbf+oWrLCuOWf
	EYRb+VQjYU+szmpqsf4g1n4JWqHc9CswR/Y+jIPbS4SCx6ouevwJITG9QpeOVAEJ+t0IyjkRgqC
	zbpoouLQ3L1PMKu4DOci2IiTZyXeTxyxHmtn3OYlslyrvS56DKFj7iwcjHJASSHnMfygDGeOWKG
	2PuU63nq65oGVncRxgx2nc4qZ7s7tLqRZmHciLPdSFE=
X-Received: by 2002:a05:6402:a6ce:10b0:6bd:8508:1ce8 with SMTP id 4fb4d7f45d1cf-6c20088fc22mr1087329a12.14.1797007697581;
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:02 +0200
Subject: [PATCH v4 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
and power domains as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..076906d5027c 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
@@ -15,10 +15,14 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,sm6350-adsp-pas
-      - qcom,sm6350-cdsp-pas
-      - qcom,sm6350-mpss-pas
+    oneOf:
+      - enum:
+          - qcom,sm6350-adsp-pas
+          - qcom,sm6350-cdsp-pas
+          - qcom,sm6350-mpss-pas
+      - items:
+          - const: qcom,sc7180-cdsp-pas
+          - const: qcom,sm6350-cdsp-pas
 
   reg:
     maxItems: 1
@@ -83,9 +87,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-adsp-pas
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-adsp-pas
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         interrupts:
@@ -118,8 +123,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         power-domains:

-- 
2.56.1

