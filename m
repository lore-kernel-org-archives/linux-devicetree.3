Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588388;
	b=48Dw5i6E07PQJ++Nm3WTYeqoGYI7YIWLya0au5oKVOFMrz9AM7Q9d9WWdrrVnPnHm2bD
	 H2xbI1WCNLJFEAp2gb6uCVh1Jq35nLsTSVN8NPrqT7Wabtjw9itNZmgZD/zB5QGAqLA0m
	 +/Kt+XDzbUYL/DyR2ANvGhu99Zs2sD21vdf0yGOJS/pd4baeOdhgdDnQXlD6Fosq+OUV7
	 x4IDBQnT3FVqhiybUyT1GD3ASNLjQqxuGqRpZF+A3rjQL/oF/hPaNb0iNsNz2DHbgiTVw
	 P56cnXMYamUS8WoQoxs9kMw/KkAIP3F5ca5IfPbVA/SYR8H03bUumky1tXg7V7WlgtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
	b=NpajODWMx3Ff1ES3/6vUbLwgMxpVVqa91mCY1xX3HOd+/7CaCPkyE3YyzhU/2TuKrghd
	 dsbOFaTxLz9T9mlupGtLuEPQ/TSRGMciQrNfplei3pn1GjqiuI7mMMf41dSTfhSvX8FrP
	 InIL/39beZgCPnVoZjF7mFdQJ1Z55OCJ2YHOADWnRYs0MLLn9He+4EAp2mb8OkWYo5onT
	 nyy2bPH+nw8ioRDhyE14o1XfIN5W8xI2X4DizPo4ZdyFFAOwWNRmFxdW+q1+XAur8lQDg
	 74rM7mdmF6cERrjdKZLrReyvSp2YUVq/hAnGp5rUK8bbFmyS0Pv7Y1cCnC6DEH1wRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PHaPpzXn;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6257606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6257606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PHaPpzXn
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so291027f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588386; x=1798193186; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
        b=PHaPpzXnenhaEzjaWe5EcIcviNTCBJUrfmFeGd8WH8ANYuoJEl5bfxAGzGuHodJHzU
         zQjtZBPYur6My32LtSGfmCUKhfPrItpxpvhWBvIwdI2rvgMx2NqHjFp99t8uUNAupL27
         ruvGoxhFpZTPHtFKnXgAWMwKCj5bXCzreenWg2Mm7kU8o/NWDbRhMJ43IlMPTV/MrOIm
         HULqmgSsAVjodQf9I73JZahxhSmJzz3WbY+ViPIvAKyBKpNiKN1XpyYipzWUnclsQCL7
         n2v08c73KX50zC6NEul0hTUjqQhz6ymBIdYueFFvdeyJH22qyIDVTNo6ts/Y/LPOlr5O
         kZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588386; x=1798193186;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
        b=1TH9l4oQaTXAv5n+gTtprXInoiT2q5sDYencex2htLxwqZijTYmgWgCmAPPhw8/Nrf
         OYkc1h3PkIjvkK6+bNXhJq9XHrgr8UcrB5tUG6nF6EonTiy76bFzGqqR0tfKe1v8COs6
         0vQ7VQCjGwSTTMZHG3l+zwpdxyrk959uhLs2nvkvTTToHHd8hhFiknE8JByiycSKNNaX
         GN3JeNCXauhl+wLAjbrtAekfpMAjMOloO75bZR/st4/kaKEFHGRMp/R+g3VxJenqsz7V
         wFbzcksSAMbQwnzcTyLxFGisGzd9nGzyOjH9eTmnIlm14Tumf5FejPAIc3HQOLSMV6LJ
         U/9w==
X-Forwarded-Encrypted: i=1; AL+hErGqKJ+XHeJb1UfvtEcD5NVSBcsxAHmGyO1ZgpN8YkNSh63ALvNOW6AMkEBKzPRHX7YBzU8CY37OesUH@vger.kernel.org
X-Gm-Message-State: AB4q+uGVMmHMTyyQpuoeUgl7bdM8fhaNXrhbE2Ol2z+lAEshQ+5r3jnZ
	7kcNUE1e1WMeNuRQQPe67vDe0WEiFh3fSIZKN7TyQ2zEnuXl8RT2bfVaM1BXKMb8dO6bx2aO9rF
	mukZt
X-Gm-Gg: AZFdTZcMFUdf1nP6xtI0c2yvBH4OpwYD2o08JYnUPxRjTywbkBVpaKTyrTjoYC24Lj/
	cRqQeahoF4mpSuD1lo5oOFj3pvd9EY5/RukcjU0TSuuXD+s3X+/wKuQBDDULICZcWtPmZk7mYjN
	prDjetc5TDzsg1b6llofhfL5pXIbDybQ2sIXCkqsazhlDEm6EBg/WUK6iZ9SPZoTlkQck5LsS3n
	KKu9buBTcJXV2XDWy9LSHkRhjnR6EcnDO0RedpvZVElJQWQBhLonleDOGemkyNEdKpxhWdTxsK1
	aY4lXiCFSZlt2yB7d1aOAIMaJEMf+n9foE9YrTytU6Cez18ojpO36AVJB+JcMtWmQ7K34Sla0AJ
	ldLQWiYGYhgslFJE3+2MSzDl54CK6lEJjWrh0yauFTpVDODgzXLF0ah3KqDUJj5lAAO3EfkWuy4
	pA5RRPeRnBN6yAJA6tktgyv/3mY6d80uqLR8YxhGjTmKfhM5RgCqYzG/vFGpCSzPtLkBIKYb5+r
	ocm4VYv1HV5dP33pZNO7bmALAcrnZFVT2pKO5nwnLfDbnlzzUo1SlGOL39Vcus/lo3DJVMwkY9o
	2s/JjafY6SITnFolDb5a4NQ11HiY47WYZezDa0qccBGVCNlOXP5woN/VsAyc7eqnpj9U7RvtVtm
	ZCB8lcUyKkW0dBUkIIA==
X-Received: by 2002:a05:6000:4313:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4ec1dc6d941mr8975904f8f.17.1797588386157;
        Fri, 18 Dec 2026 02:06:26 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm18448156f8f.52.2026.12.18.02.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:06:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:06:24 +0100
Subject: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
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
Message-Id: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
X-B4-Tracking: v=1; b=H4sIAJ8FJWsC/yXNywrCMBCF4Vcps3agiSRUX0VcJOlYR8yFTCtC6
 bub1uV3Fv9ZQagyCVy7FSp9WDinBnXqIDxdmgh5bAbda6u0GnDOhQNKHKzp8V2cCHpOI6dJkHO
 MCz74i85ejHVn8s5oaK1Sqc3Hz+3+tyz+RWHe47BtP/tgMt+JAAAA
X-Change-ID: 20261218-topic-sm8650-lpass-bindings-iommu-fix-a6956a3eba52
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1083;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=YM7Rn0PW+ZSp3eJwS3VBHSCloBSwnIvR0p6Pa8IRbuA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQWhFEPtPTBkgw662ZYZEjrsuQXRb7Pn2ANZwhzz
 C5LaoJCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUFoQAKCRB33NvayMhJ0TBGD/
 4nxgY/YTDt11F5n9/eSkC1HrJodHd8U0UhEjUHQ+7Alj7qkHiJBCcWAnb/1orvBFOZJsk+uawhXvYO
 T+JjncL+DSqwHesNfVRPQnZecF7Z9bKiij5wIV6DtsPhGbgsOKTZiM7HtqNDGUYEKxAJhTD+9+NVSK
 R15t0CJRqKmcT79MNXQF7HYAXrOAOB+KYxgf8WGT+wIdPmowvfROLKYqgkBWMm1uGxFjkcTY84MNb9
 Sg87oXYNf7+o8bD6mzOA8iKeUIHHx6IuB1pC8wL9t7oKR37FxAyF68B8OCNAJYYGrKBEB6ifMYGf/B
 A9AEsCPqaKKaK9n/0hnH25JFmBI+lCE5nLLkyt+ABdsKRyrF3uVOXQXGQd160GLAFhzIqSF5oshXd/
 9puMrJ9qTh380P38C1OBXoRB7DRPrfyfmtHFLbJNm2ZG5r/ehTjNjrafzKphjURpE4GCAPu7dgtG9G
 hR8njnEhjYRz3+xAryETJAkxv8zQT2uGTWo6TSJHmn/9BBT4ARI8dw8a6q5kC0uUyeN/V3KShzx1x2
 DH1SOZI6D4ZRONIvl7xHxxbrXUyaXo11oZEmYzWKuB5wvuBiwu5L1p3wECdgVmctVz/VpGOBWM18QK
 EzPxBwi71bLaDFS6CHXkLDuENaeBRVJeuI4w8gKSjnmXvNvqotE+6Qno6cIw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HDMI DMA uses a separate IOMMU SID, allow
up to 4 entries to allow the HDMI SID to be declared.

Fixes: 72a680046576 ("ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS")
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index f431173a0e88..eee805b96f12 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -57,7 +57,7 @@ properties:
 
   iommus:
     minItems: 2
-    maxItems: 3
+    maxItems: 4
     description: Phandle to apps_smmu node with sid mask
 
   dma-coherent: true

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-topic-sm8650-lpass-bindings-iommu-fix-a6956a3eba52

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

