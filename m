Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414827;
	b=wdJ5cB1sPQszhM8rFXePtTzAjMqLQ+XGjSxbi8Al47RdNUrYvc5mEjCh2caK7+OLwqT7
	 ae6Bq95Mbi6XQljYsmqzOR/jXEl4wxsNU674P94jBWoOYm7BpO1FCl2tzhNjdnQhmWWse
	 5Yr4VRTctZ29GAJXszEsWWcWSg/iKWy1w21+waX7Rn+0oWgUgIYedHvulwb8adSKjX5q5
	 kFDws1/uUsicvi7knKKtwlVxsjKvfM536kvqvggFVdMxubqj5P7UlpQC9Z63r2/lKe/eV
	 yjPcyR04nupPiJHpWetgQJxQoksAv8E7LvxqapqVKRQNNbPajTJuTlEBRgu0bxfXnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
	b=Uc5XmHKmNzxwltcdnvNd/WRuMdBdi9a55lLxxTrhl2+pTazvPZmQ4WnwbOn8OuBCtLnJ
	 O92sqvvg5iwEjBwxzUn/6Rv9+rRI8DTeObwriR4/BAO75HzNIzIHYMMz7hwDHSW5CoVac
	 ADfkkhvzgC7mYQDOt5+HBekAA4d2I6kRwTNYz6hMUn2efZ6KnlSj+aSi1ZoXSYb9x0ZHj
	 aJlnV9uEimZa35r4FE7Y4WoXN5wRgUjdZSDYbkgbL4H1jf+mTovnETerlbxRuG67LpEXM
	 eEEF3CchNjVul7DxNkyPSxYci8ehbziyK+Ao9uCFTS0RoRuJq4BcQWwzkgOi6RJUoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EnVCa/4K";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97905606A329
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97905606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnVCa/4K
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc28257948so16847105e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=EnVCa/4KW8bEsV98k0t5H4SWhHF/xpcklnavMlYRY8/OlPiUGCutr8j96e4wspgtlk
         rswqlsf0MlpX9ZYzPiu57Xv+c/z3ol0emJ8xcSD0QbTWXLhycTB3B+dtvH8LyM8ybBEc
         i43pUFTisf2FHVH0evJZRA1Uq3bpf/Mo01Pe+LDw/xm7ThzBXgNBiTV1ZiVjlIFvJGlh
         0Sm35YKQ4A7jOn7zoHOAG38/S93prmN0p+hSy5fuMCRE9UuZoWaMbOofGcHvqqyxMFr1
         5/V3x6iaddcFuZUSZScJ5Uqbo5w+a69wZQWg0nmw22FM4eMDRphXzJPMyfcBlKxWQVuz
         znpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=BSqX1i39MeV1PmJYFVUY73oxF9mQpyLLDuZ/TYxfQQp0d3XdSFX3/ptl0CtYHrCy8n
         KRbwOVMmGh19tQOXs4WcFx1UTvbMEUKPorQL7lENQx12Ec6hadefSvgVLxBMiTCX4Eqx
         yIgF2PtY+UkwEdpu7WmF2Y8bZjNe4rZU82JJamrOjpXx6L/FSym5hY2u0vm0zSG/SeW8
         kxGWjbJGDJoaFH9cOqom8Bbgc0hhsLH0jJaOwBhXASDvDXdJMf8QlTjh3lWd1gfVcRZh
         AveXNdfjMS53BL1jCjC+2lNUqaqPnpdHEABH1g1u9sJo6hPe4d9sKk+bN48hB+Q8Q8q9
         Huiw==
X-Forwarded-Encrypted: i=1; AL+hErFwViY3WJT30j6daMfXMlTm2JBeRqPz676ItjSwlXtduvagdiy9RjoDSZCjIPa1YqsCjhTOoYmBnDdv@vger.kernel.org
X-Gm-Message-State: AB4q+uH67kA+B7qG3tCEUbcu7QSrJ6TaTtE8rtWSj0yT1PKSy26ge30n
	joDSRQLlsucNAhCKmvipnjOHqZBQp2/p0OHEh0mUclvBO8tmPZ5L9i8x
X-Gm-Gg: AZFdTZfqmQsBu8BdQqIR/OYgk3yZH0AbdtSGe8N2dTm9dAUGTVl3aeT8mXClOgo0KCn
	hVY5r3D8etmtk2UJ2V9Ff8iqog4jY0KPFQTxSdRvji//CF0Gefv9NlTuflzn7QY8VUNQsqxwdd6
	l7FbIBWR62h5Mup3CPuTPhuBtaAh3kYj9sNbkOdeSy4kmfBemrqj8PZbdtIB084zdCgVS71b8Nm
	cfnZLALlOinH+l/shGkJ0qXRjyB/zGzcQku0vuCzZ9iOCbIhP0z2E8+35KciUqWFiqghdh7s6l/
	XLrzmNeAEadavixeeioDWn9JApaoSMYsJDZc2AibTFkzjT794yQJydgJw9AuKx3TUuayMhRWR28
	nnqufqs5BluoJnkUK/EeQAYi38ikPWm6+v3AeGUq4s1RkfuIfqXnvKzk03exqceId5Xh5HMTLkY
	OFfQo81Xbg3/i+zNfFRJi1CzGRQangu4TC9TREZPsFlgcBpEH5A2hcDji47HQ00HKN2hKjwmxgR
	Zg+5K16YJcLIQO06paAnu2QX9sBpWpxWTkHnabUWwdQfPs8S3cGyCwuqnWxVdkemYF6+IkTWmp+
	ONI4I858LPFk5ANGlMUcoc54lG2Mx2QIwUyZdwxBb2ba/w2rOrR+SNmbbdLlwmWeajOz/QVW+hb
	3MCVlu6MWCpxODStFAOyiLLJfeJUO/r6AAt3IYuqwiA==
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr40517165e9.31.1797414824868;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 10:53:31 +0100
Message-Id: <20261216095343.2504526-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

