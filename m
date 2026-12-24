Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139052;
	b=VTpr9Mrqv7CshjVPppEq8Eqbyqq9tSttb/NHL64Pj9rwkZ6f9NPAbIHLEcK57Cy9Tfjb
	 8UC/RXEXtWoUdVYY/oklb0zVX4ecxChgdUvc2l3784Y7270GxRyOObsXCGMswuugwsZQH
	 F4s/s7fiOhNzOgqVsDRLuwRaJjxgi6gKD9HP2mZHL2mDNR+h/BDyg6OpBHtKoPuBkY4x9
	 vc8ErzzEzGDCAh5rG0aEPNlBVB6Gpv11QkXYVjKlceteOSeylz0iKE4pGpMsi8Au9KFkj
	 dlYemzXNBKwCGloB1qjXmRuFyM9S/GWxXQZ5XmMPFSWll0wO0vmib+c9lYGJa+Zqazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
	b=gP9ybzvXzugESaUYy7G1MVw5uiHACEDLjUIBRF0Ee3r9YbygeW7Q24/1ifLAZXa3KHak
	 zTH9NvlBwyEQwAbyCmzlm8LHY6dn9U7zyqY+nsPW4x9nt4ztNNwrcSfWn3tMGE5Ws+WzZ
	 IuODMPufScmkTc4T7koQLjg09UlZe8pQHGeGUVLvTcY5CC9u+2iYlbFABLvrRULbUg3hy
	 2uJMmjuNpk9SS0eqqi+yzaJwo7m3Z8HAeGAFXVVhkt7WYWFDv7isuD563KwSYGFK4Wfyl
	 tQoqjqQLU+OCItH3rhRpzfGKbFTTTVDWpLOavE5HVuFIQC1MDi3r3feuOI4aX9o9Ycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5JOk7t;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B15606A334
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 19:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5JOk7t
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1305692c88.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139051; x=1798743851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
        b=Cg5JOk7tqLZXhhDSaVSkmbGyO+yxXFD1d6wy8BE5TSfgxK0B4cXYmbSsBIS6xWdbMH
         G2yhUn9AEbwodkOXKAjZQft7Rc5SoJ5AdL3gYVvBYmXMbDpRn28T2tSLpmOMO7RMHtkk
         Qc57IwFNJt3EZrsz8p7yS/ICHstykBIWzVdXydMmPNMlYmn3L2pK8YJ0UNoMLudaWw+6
         7ckKvc0oPwrq5lv0dqQZTqAcioUay03MJzNeVDnHd3XzD4hJSfeaYfq4cllVgcAXloro
         7r9kzJY4fTLxR1Vkg47FcOEGtiIrhAGtHQv6JMJ33kfM4ZCWFLzPezjrRAdgVzsgXfAK
         0sXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139051; x=1798743851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
        b=kKSkJ4cLGsb9ZEqZDoXMAz8zPZNYPWGs+zA++q0bq9mbhvfBk0QcQs9HO+GFu3ZqE/
         wkg2Qzhw7VCkmmpT58bgQyqJWbYKOWqGd6HVRe1syI5WW3jS99eXX0pnZ9eSdLZ6CwRl
         qDnJ29dl/we1H5PxDkiRsmwad52FvO2EUEABDftwoCliCeq55WG08Y17o4uNC1ijqPyx
         Em3NfgZCblUgxLJZrWlGx/gmDMhL8h6DCcZXD22hEmvBoG7Kd8P2/skfS108PCa+cuOt
         4mQ6h1XCylUN50VcdC+YRTK/uAe6wrPpdrPNGpt/DBM25frNXgRwHXyR3AHGdIT3Vjbv
         WKTQ==
X-Forwarded-Encrypted: i=1; AL+hErHYb6iDuP7PfKem2R+SEWipANtRTQQwHmF0zEYe82cq1GuV0tLwDbB1XAwypjg058JrunyKxOtV96cb@vger.kernel.org
X-Gm-Message-State: AB4q+uGYIVak3HiGVlLGtH6RbMm1LYSN5CCCwjvo1zLYr6qw9hvOw4T9
	oZKJpTYPhFsPvZYttKz0b04Y2qjmgGkum9LSBPSTxQId3PYrMay2PGTK
X-Gm-Gg: AZFdTZfrDLlQTV1k41tAKjBieVzGqL0uR3MBuIT8HOlNb/6FZ8FnYC9qlbmZ+g5bcjE
	hZ4b4fceQjPDn2DXMuyvv/OLighJadaz8l3BsKzKOISdxVZkpMXZG2X0DDqtH01BjqB2OOAbfAp
	vbdcChpBsWcPpephC7vffZ8wXwTrQHN1AkLBDlNFHEZVhtCq70YVqPL5lfb9TKRsoBJFY2Q4w/b
	19URf/ni9svpoIQbyQS4LVmyG5+dAHWRrwUWLymY3gFRJ3zirRViC+zUp9ZUxFOOHXdt5T/VOwq
	s7WnEK0N0naoJvKZmN7mSLC04+7oI0LL57iAEuHO+ENB/Rgi9L+Ol3o4q06IjDlSXd0OF868m4g
	Su62EgvWNFRqjV3IZ1GHqaJcTc6glYPiXtmBBvH5uHyvm/ZkqUPpM3YWntwQs/ON3s3UHNXGybJ
	Itqp5NjZ38mypq4wx/Wcu4u9IXDoFFgGb0PYwNY8wtvcp82NsRyeqiX8fpBvqtQYi2pHO/C3RRD
	5dQ6ZmZPZP/IlnFyD/zf2z3gTG5Y+bomew2sFYKkjVyQ4yq4xupDFSSGj4bDl/37+tekwN08d0P
	D2hgFT5q+UkaFcKaFuogFcZYjjKaPj70iaMizsrMibdIvrNUizIEHOTOQYnF8HyZT5WiO3dD
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr11540716eec.19.1798139050924;
        Thu, 24 Dec 2026 11:04:10 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:10 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:35 +0000
Message-ID: <20261224190336.1439-2-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224190336.1439-1-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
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

Add compatible entry for the OnePlus Nord CE 5G (ebba), based on the
Qualcomm Snapdragon 750G (SM7225) SoC.

Tool-assisted-content disclosure (per generated-content.rst):
- Drafted with assistance from an AI coding assistant during an
  interactive bring-up session on the device.
- Validated locally with dt_binding_check and checkpatch.pl --strict.

Signed-off-by: Bhushan B <sinofsovereignty@gmail.com>

---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..44242f6e1 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1160,6 +1160,7 @@ properties:
       - items:
           - enum:
               - fairphone,fp4
+              - oneplus,ebba
               - samsung,gts7xllite
           - const: qcom,sm7225
 
-- 
2.53.0

