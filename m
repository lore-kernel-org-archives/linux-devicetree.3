Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245959;
	b=lyGRCWzOlYGqrCbXUqRzqNhXeM0hP+LQFfz2gsO5FtXITTVvsDvGlO+eqOKR4iBqUmIR
	 WMERAtN6tyMe63MoWCqSoPhExx7kP++z2IppKY0QPAwKDSPAKtc7U3Ow6RRrjTSdhUHtx
	 2dDUN0vaPB9wAa8qckyCcgZSuZQY557bPn/WEQOHkHCq6slz0iNUbaKS2qUe4zXooeANn
	 HimmucDQPzAbyCLPgkvZFNvktLVT4MOSoeJooKAHi4Y7evZLgthbeJb6rWm802JtcvSy4
	 F9Z8fgkLRY4qwDSc+y6LnxBVavs52bbACUAONB3opRCa2rhXXL7aD9ob/vKlpxC2EOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
	b=R4f9nmKGfOK0ExA+2bWOaDs7RrKzdl7kydGxnZ4mqzJ8WVFAqcsIxPXTOoBetP/wMIYd
	 E62oluv8gFzV/zJEpIbQXyhyPkbyVtFyaoLw3G+YcQHAAEySOw7vSLPEAYc1J84VehnPd
	 Y7Ox4Fh5G4gWG7YAXfNs9AZCmRFFUEheFGE/RbrJ6lpYrc8rT2WhZpoZoRzk8kEWJhQ5p
	 /j4nv+oL7tX/DIwyzt1GcIQR5HQCd/vPPKrDbAL1Tr0va7catdwy3VVAepGldqMbvLtUe
	 DsWZNeYHvszFrb5AZ/J+3YYBh8BiecqXN4dyj+eJOHxhLrAM2vmdv7ovJEkYnJPmKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HShVGv0Z;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD79606A685
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 21:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD79606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HShVGv0Z
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so113255465e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245957; x=1796850757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
        b=HShVGv0ZAi66wsXXABlLG0Zz+MOA5zq41a+lOCXc8k4laVhRHzZHdPLYi2D2wMoLoA
         fF856R6FqxRv8Hu368AtajLAavvZBaSFKx1roMmW5BdAugW4uhzCKzGR/Cc99MVeClNW
         B86Yd0xv3BaFtIP2GTffQ0ByZ4+UNvtVBYEROhwiKg1i1aIp3bHMsQPpo3W6HUGH8Q3K
         6GfpFV14jGxZofzVNfS9UQrpeaupGiZtwZn7nX+YzNNcykDg5X0YMoE0ziX81LrdAruQ
         Dy4vSJZHDZvCfiA1VWca6u8SRfdy3HVXzSk5tqPn+No2WYFK0Bqd6b7TbX1mshTq5W6g
         aDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245957; x=1796850757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
        b=Ipeo593gXJtPlU/rOmuWF1S08vMTFiO8K9folk/ejbo2r72sbplHVS+wWLlQ1Nt3s8
         SrulhjGthQM+XDz3US1ep3g/dIRtCOnDpv0SsSIsnxYjn4lqweM7IgvioM9as5s9VtPf
         Qq7D+uajDdhcJ4mTmKOArrNJtFIdIziabM7nlSTKDE9Tnv/fYrpf5STZVvqFyl7PVNUC
         ddpbmEMYHZhvEHPFZ7sCgzj8IST1/cKORptEIPZGme7gLYgS0cw+sGzl0F9i9Bcu2ZLo
         e2t4CW8eYjfv7uFtmt3nuX7fGo829KghE2XNdjDjyKyxe6JgcP1577AybgaZQDTwsH5C
         uTVA==
X-Forwarded-Encrypted: i=1; AL+hErF9jhr4ldDki+ypeWrYHyAuF4Do4yaMk/GRLYmi37kHhr2GCsRmjBuuwyB/LL9SXWK3ouPd6hwlXdD6@vger.kernel.org
X-Gm-Message-State: APuU4Z8tdolzfgfn8gPqNr8TQvM75llP1rfah+E+NHMzP7S1aMdMAoVX
	SmokYOF7xV+KV1QhMaOuNFv+gvqhbtWS+ZpGSMY39m7D99IqHPSlxoXW
X-Gm-Gg: AZFdTZdla2xD2ofiZNul3epc7edGXaTnK6bZ+y09UpZ6rVd9SydZXhgLcqud0PmOyFV
	ms/lqqVduiyZmFZjDAesu+fsDQ7zU1YGY/OqKO66CgcWv3RE2/k4Ru5vxvw41GM/VbHF3jSuAp4
	AeCiEsgmTfIOb/otmEmUJrOrstcRYZ1LEZh7CO0FIIqWNYOiBoQB2Y+axG/5rsv+IFeEuMS1xXf
	DXfMlZqUwOWxrya1RQ1NdJXFbhCB1hrHl75VBrHFPFPb/HDCFHNLVFWVk8Az/psK/eHupfqDPkR
	4l+ja+WP/vaUgiJcDLTqxdCEL1+yt1syapelMg+sF1Ksm7gr/oBsVJeKD3lJcRxx5hUMGkH0pMe
	uJnzXst8CA+fSHhIRTSsK3Dtrx2JN7oIAm+EOBEKuNSGRzrj7c/Q4pHrB2yMMk0yYETG+0QuBhB
	lAu77kEAQTQq2jrg3V74scyLtfCUtDSJRAbBfuFDT/QEYQnKwt4VQkSveEPM0IuG3gbT7ggKAqn
	wpQbT3gTuWbZFnHKQ7gWaRigUTGKSbDyy9H/NPowAYOIMo0pwDWE7ome7W60PGMMriaoEzZu+D9
	8zMKrrHwj6rvL5tsyvl5KdQ9pKJFwpoLO14qvPSs3lil1P6X/BEPrjBo5w5ktIFvz9Bcra+m6mg
	b3D2hsSBQUxixPMTqm6K+A0Fkvv6xA6bmiR6p3Hz9k/UMMItntuz+GyiVtBcABGCpHJ4kQ0my6i
	rbRAghPPA/iWYI
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr816202805e9.31.1796245957139;
        Wed, 02 Dec 2026 13:12:37 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:36 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 2/3] dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:32 +0100
Message-ID: <20261202211233.3024959-3-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

The GPD XD handheld has a 5.0" 720x1280 MIPI DSI panel driven by an
ILI9881C. The panel module part number is not known; name it after the
device, as other handheld panels are.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 .../devicetree/bindings/display/panel/ilitek,ili9881c.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1..2f4f462433d8 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -21,6 +21,7 @@ properties:
           - bestar,bsd1218-a101kl68
           - dcltek,dt300249
           - feixin,k101-im2byl02
+          - gpd,xd-panel
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
-- 
2.43.0

