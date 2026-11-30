Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062770;
	b=SrGTvk3l/t6zUhpERuja6YUExB6iVhKUFCq4WqcIq8S1evHrlQSi0HFMKTgCvilVMkuJ
	 eZD/VBGuJDxUDAq92UuT+vCfwzAKiyMB6pRV7c6xEz+QioeanYTQ2BP7Nki95GdOTBeOE
	 SSSzjO5n3dJEGZc+JoXfH4J74puNvqjugteLC+Ayf1waQzWLKrMEtOG4kQoIt5VFd8oWH
	 JW99d47pDbxOSW9G4n74XJzeOstMgSoaIM54gbhR2nlzJGkAtIrAYODcAW3xOmJl11eI2
	 Tj6cawQLFS11G+U9YDQRoKLPdBu/OZwDNYMpNdRdgzQCsxf/SMYQSlpsFK8xYkem20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7JPw3XGrs0s/D1H7OUnvjHHu4T3ubZHucQgvDT3GmrU=;
	b=s2I0jhJvprIENRLjwpcEHol0WYZ8SAAvbtAMqrdnoClKkskgk/F8JrCiKYIgDVoUgnra
	 THdma2kRrj3XSIxZL2RUEhNkuLrqb0TZzw4h26YCMhTVdYkOKba65vvfW7XSIerynIVb9
	 y6VQcxeOSpOMJUXCgva/seeokOuc6esXSFXIdNUu5vzGEzLtNS+9E5ZgnvZI2Qr5Ol2wJ
	 Xtk8QEzEzDit3SXTTbK1q0QlM81eeMaZk1qLv9yjexaSoiHRDCsGUQO4NJUPwiXsPNwT5
	 v4XZJr1TUrjeeP8zYV/iFQ+X1JUQp53tjpc+pRsvjflfr+qnhnhIbJCWeCsUsJxf/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kOATSumO;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7767B606A33B
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7767B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kOATSumO
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 6CED93F781
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062768;
	bh=7JPw3XGrs0s/D1H7OUnvjHHu4T3ubZHucQgvDT3GmrU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=kOATSumO/4RY4iae4NJRwYq+o4V2Y/0zZD3PZm59dbqDtOhGYjARJknescw7rc/DY
	 i2NyEVFKPqArlxOhKCUBrkQBF95YNU34BuOQcpueB3nXcOUXaaRhODX/3aMuuHdsr8
	 zSvkO2q89sZa21LM3sS6RZK2zgryMQPKOq5BilRGUhU33j7COw41NPWrP7atYioWLp
	 yw0oFQzmpsTq9BdL5Ol1uI2S6GWFQ6XU852obuNcYgYz0XA3zoFwJt1ntYVdmvsO+g
	 COvVwln4PRbVzWewX/GWnvXkZVdVtwgeAv0rMRsT3g0eun6PvLdzWfcfMKOjcF3oDj
	 Q6ERQl/aIauP1axv2MQUiHk06/nSwyNg8jBNWWAinFjInEOzfKn/cU8EtUoXN1Eow5
	 Exd9KRqO9c1stVojtQdQatxcxrVepCJ2//1mKJuCvdDCPEqTOgGRlzKbEKQEGNf/zL
	 M0Xj7JsZsni2q6YUm0eek35oUNyoaZuSK6eCTjQTpL7bXDIsFKRGi8CNvyl5JvZcZx
	 tw/NAqgAYN335b7TwLNEbzOMAqKfkrYUWqPSa1MPIbn36Ge1Q77ZV6gjpcibHuIWtZ
	 zFRn2l/J+8G9gnAXI501Seri7gQnr3n745PAPjzmQUPK0lFReSS5gSC7BXgMsZNYDY
	 wv6Jx1cgWpcblLgjuL5P+xE8=
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso6104336f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:19:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062768; x=1796667568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JPw3XGrs0s/D1H7OUnvjHHu4T3ubZHucQgvDT3GmrU=;
        b=sw/PblJymcpgHLgMA4u0Hf5mdAB0xjH1Nf7OljHJlcLqfwh/oD2lJfv3C8MrM+tzS/
         vlit6WQTvPPir1HqsdLk1PtW1PIozN9XapmLcbWTMwaPuWcBhp4NMG0EtcvAZDiI9fWb
         xl579ljYbq3orw8EJuIrxxb02EZBtfmKPkTGnrILRguIFcFNN1HQOWJ6kpw82yGl4DBJ
         jKSRmRp7Nlwwb54x+StiahUuhltTkFGgdQoZi70vQVQG8xVhkNc72JjyfRYxcSkCPovr
         qx/x6esM+UkrsxDoY7ssTu5M6m/EEEbw1hu4zior6Fc9jYvDXY9K4SMwZsmM5YUSDNeD
         MhwA==
X-Forwarded-Encrypted: i=1; AL+hErFwFNBuEj3z5tBnYpVOz/gv98WAsP9D/VTMDttEfpykgFCJfA2t6kgRGY6O3YG4jE8fRGBB6qCt69sY@vger.kernel.org
X-Gm-Message-State: APuU4Z+6Tmz+qDz1RH+SfMbgigSER/Z0bta3OPnxaTYQbyRHjYhZ3wBF
	AJK09nihvYwBfTwOVT6BMM588DN7WwmRYv0BUIwTOPOzQa9vIv3hqLIsTDdHUMQsMDjiCS1Yr92
	okvj2WxbYf/dUdFbdisbBA+XJFJb7JoPWC7YTaQyfpR0ZTlcs4mPRyuUZpTuY636g498WaDoW1s
	fj4G8=
X-Gm-Gg: AZFdTZdf86gGmMzipI1j2BF01mzTkkKEPoAExfbeNoN+dJekNu6O/wRu+JQrKo/QgSv
	gs7RJElETQU3JLQ4pU3A3vLrQgdGysojrMxbcCeDKyGEyAtAvI8+nDfWcBmr/wpULZUGq7sRW3i
	JDAK+SZc99NGvQu3IdnDtQH2aUvPDWTG+XYKcEMHZxHo3Kvb64J2yiP4pYiG1keQLuE8iySKRaG
	6+8c2IHG1zYYDv17bw9dGF/iAMcUGgpQMFHLfTWNAw8gqXd9WEtqP8XZXBvnxy6dF8vUDHDEQjT
	FVeJfefOacxx7KYufSM1YrcbA8u7sRqQFCuPVnVQ4qIur3zW7tt2pN1P85vRa4/gXWTSrq3y20k
	+hpp5zLyK2oFSR1dVQr6p4kxIyaGOk0NmnbjwS2kcJGWHAeDkDorl4FqpJug2XzocyJ7DbKSMfH
	wLKW11g7/JvTFVxoi9qc7FtvSo
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr70363784f8f.19.1796062768008;
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr70363750f8f.19.1796062767656;
        Mon, 30 Nov 2026 10:19:27 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:27 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:13 +0100
Subject: [PATCH 4/5] dt-bindings: arm: qcom: document the HP EliteBook X
 G2q Kalambo variant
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
Message-Id: <20261130-hp-elitebook-split-v1-4-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=881;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=rlwCpwBAT7U1BS+XBo8V+EJYvbhaNgtlAQx4Lp8veio=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4q5oHoCuOhVMAgnNwOIiYHJu9z58Zn6bj0D
 2ePCwgmVl6JAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KgAKCRATSY8DLM/p
 2pggD/4g0ZOgLzNJK/ZDQnhliibXMXisi/bgxhc2L/N9yvAKwbHdAzlUiQeZuBUn8pG1+jMPrLd
 0DwPh26BoFIfDyaA5DOt38lCfDvXfLCiwa94ByetJ4G1JLZpOY5hXFuAHc5EOl6ENsZnIlZtvp8
 XIuAb2kUDY1VIxXBdktPznFIJin2L06bICN5azB9+5ak2ArfbPWIxrRXKhfIXdlv4ykY9bqT35I
 4gmY4E78DtAoAzLm+lEn6Q66h2PBJzDA8iFWeH0KMm2SGz0GWwclM9BdDLWJXEDw+ueDkl1jk9g
 6NRSrrCvWmZ3MoRNg521MNj/zbCnCjvHCrOyN5eCkJcWCuSZfRXm6LR/5pFqVOh4K/u+en50myr
 Ei2/D8FJZdYpjNbQSP+608VJHCzQL3Z5L0aHUjtbj3Ab3C/6rzW68EFOdiutVstCROOirxoonuz
 QbWbQlGblrNyGn6TxF53FWOy6RWHZCia7SpGHhX0NPwqjDn2KYJyyXq8e02wnGDHuZ7u4RaajPS
 4l0FPhEclskyE/R3UWRkzN+mNZbftqX7SyRJLoPhAUrSGxyc6/x1KgmYFOXyVLs9t//pyb21W2C
 REY2jZD3106nDqSXO2jSfVtIm/w7Hdo8oTQEi0PeYhqtN/C+ay8gCciIMzmQ1owXgdPgzT/YrD1
 7wZ/FtNa7HE+VGQ==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

Add the compatible for the HP EliteBook X G2q 14 AI with a Kalambo
(X2P42100) SoC and LCD panel.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 2c436b4cd9cb9..ea1bdd227eeb0 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -211,6 +211,12 @@ properties:
               - qcom,kalambo-crd
           - const: qcom,kalambo
 
+      - items:
+          - enum:
+              - hp,kalambo-elitebook-x-g2q-lcd
+          - const: hp,elitebook-x-g2q
+          - const: qcom,kalambo
+
       - items:
           - enum:
               - qcom,kuno-idp

-- 
2.55.0

