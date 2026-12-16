Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436237;
	b=ucCnyihKV1IcQplftcKEuFEmXDLpWz1toKzbxyP0ThHBiYbpLCBs+cNLu3y2k+Zw6BA8
	 9phRfotE/wwEywt/LPABfzs41JjVNMOLkVBcwPzVMBuw73UhMf7jP2HqmVuEmpFW5fF7D
	 75jpEguZNCBJF9RvQB9jOqKbTiShAFjXCr28Nzoqfpo/vGpWsInlt4ByT1HAHWuBPfqXu
	 TS6+OVvFzu9FblBsJOD7FJgG8t7f7tGmP7DgKu6YhgtF7pQ3lg9iVQr3U5WTj0RuGkoBK
	 +IjPcz4hf56SI0So6azh7sItxRu+NgRhpleeLYzo1ftqXkVHM/cY6mmDZhLjbZjwH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
	b=p8jA8B7Iytx70aCGsZoqjYRxXQuCWOQln+oD+U7nIudZTo5qJIknVBsQBHqn45fngikD
	 ZIHRGTCKFYNhzWAZhxuzEIpNe/YvGdNibQARkseORKP/mpJZuVeEIcvUjd+EHNLhPt0n1
	 M6HnR3gsTAf1wO+UBuozyjRQvbapKXVlQO1At85ZgHG0bP81bMbkGG6W3IwiZKK+Ogqod
	 7osxsTkJgVmRpQKA4sfSPx0P4gfOJ6PYXQKbaawpetrjo3BiKdrnMey92B/gXF/e+ZNqE
	 K8GLAGPxIL52RzPyPDpNxfYBQJyFqw43H3Ik1AUftCn4YNG3ZS2dDT4PyXvfALoFu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWecPuVI;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F02606A6A4
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F02606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWecPuVI
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1710832e87.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436235; x=1798041035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
        b=rWecPuVIf6q2KR02rMU7eWBVyOWtQy7dVUMBz7IE/i6RwAUaW1fpJw94Wx3kcC/P7w
         2d2imdvrFxrvyYGp39Wj7Q8Evc3cV23aQ7zAiM0+rSKwcdH7iR+e6SoZsUs4hM4Fkp8j
         Ui3xTeg/6xnYzUqRdkho0sUZ3zGSsU6DtL0L2Yj6odVxk7zTEULKP6XELU3gD9l/KjuE
         gDSV9XF6AtBoLgMgCV4uzhErP3Eja9gMGxwHdHcu+EA885vZayRhIt/U+D+UlmdBKJmX
         esqyC6C6lGBNIA0xhdwu1lhcQyavyY/jkGNVy3nUTqnjqZ0ShpQ675niBLCBfoVTIJEM
         ZO8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436235; x=1798041035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
        b=RZk6dOzOKzfYU2dueqAoWhVrPeQP9gWk16/cJR04g6lRmz4VN0frmTCzTT5J1SWuZg
         Bfjgv+7ZJYRBo3Nnplhr+FMvTbXT94/Oh2dOtUrRuC4GVYEMAeUY6FuZfSW/jvkVMz2s
         QxBY+qm1mxXIE54gv282ZPA2+7UsonMnuDantrCLi8E0RNRIWm+8TMsU/F8/SEABC6qT
         eiRlPp94Bxw4PsHA/YRAG0Gl3aWXjLPJU5yssRflipQ5uXDcP1xQkTGe4RS4dZxF8pCO
         uuNrdb5oeiqIzJQ+A8wZac1xicU1pzUqcDFogR4v2cDtPKmHZ7r7yO4fhBHIvAQfSxVI
         I8qQ==
X-Forwarded-Encrypted: i=1; AL+hErHHxsyQlPtm9/Rtlv7aUz1icC1pCrRP+voGc4EPrzY3ojcccpEExctsJpKKBb72fUkxasK97vAppZ+u@vger.kernel.org
X-Gm-Message-State: AB4q+uFf0+ZqzePdGpwuhKVRK7eOtTeK/J9b8d7ws0k+cyCLd2mI2kHk
	4E66rRoxGVs9SkTyRVC5/QRd2XDB2GiV8EZwnYuMupQDkRTQ9O38gEXI
X-Gm-Gg: AZFdTZemRZO/cCvdyaAK9In9zVloC98tB8k7wx0yF1gu2cnL0sfQmZbwmjQxlz3E2iB
	63Whd5+QaxAKTNGd81dd4MjHlNY4HJXjArWN7ghorzg8iePYEuBv0h638p3vMliKtp5fQZ75ZuZ
	egLXh5xG/PM+lEmcy8NB7wwsdFY4I4e9pgnCx29e23LrU8ffSjZyxkNFgEOPpTpcbV3JcXIPIFn
	S7V5HmqWHc1gNWfqUjosvmPGzJ/wzmpSZwEJQBFwFT53mRs59qPb9Ld/zmnYi9QlhFzNxNwNp69
	/z9bccRBJBxZOh5ZNH2JmIZO/clGENC2xvhH5ex4hxEeHA2+fMFE8pnKlg6cYIcr4wFgGUME3zF
	+QVJRgOFvxw50UaDyGvK6D9ZoWHbi2OYYQw6THSqSLpRX73WXrHb9xtEHGtKgi6uelZnK3xGJUD
	WGR++dpbAf2+wCg7yq85B7AlWzi1CRU+QJAQLa9vEoD5D/izEBRfGtriuAn6wUCXYRiPd9nC5qM
	PCZ9UwnvRLIztI8Y5xk+BApUTo5GV26IqU6+M6PJJrKbIsiJgknZeVVGAlO+oCG4c5bXMps5ZEP
	lehlFBnsLhuiwTwGzGmV5nBLpv3Zm/Wzph2R2uPldOSBxpI1gVQXTpaTnHHX5rHHeSsnqagOjPA
	X0JH65bOhPlNwO/OEf4Pd3aKJccuDiVlyVcMR6aYJtFCl/AogRmgo
X-Received: by 2002:a05:6512:3b24:b0:5c5:5377:d98b with SMTP id 2adb3069b0e04-5c55377db63mr475864e87.21.1797436235248;
        Wed, 16 Dec 2026 07:50:35 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:34 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 08/13] dt-bindings: display: tegra: Document Tegra20 RGB port
Date: Wed, 16 Dec 2026 17:49:51 +0200
Message-ID: <20261216154956.405944-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Document the single port used for the RGB output link. This property is
already used in device trees, but was not documented.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index a42bf7ed37a28..77ed36ae881f8 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -98,6 +98,20 @@ properties:
         $ref: /schemas/types.yaml#/definitions/phandle
         description: phandle of a display panel
 
+      port:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: video port for RGB output
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
+
 allOf:
   - if:
       properties:
-- 
2.53.0

