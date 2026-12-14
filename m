Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258848;
	b=JtwkVtMI+04dY0j7lJgA6MluCLLdOLstwSP/jrM/GeiZdnBdpP+xC8Xa1ZGZL0zSs3mX
	 noUC4fZnrBcCzqOl9wF9KGIbJ+j8zdy1qfpV1BBAn/+NDFwB4mHizBqFfc3mRvjXl+H9a
	 pKTNlaTbCF9shuXKhd8mFw9ZsD/cqeSmdo8LQ6cVbv8AbfV+00FeuWDIrQp9UUvprGETw
	 sX0C4w9NMgLR0MYE4cQUnZ9hShiaThKIWV/84kv4PPklUzAcLdD5c9StLssn9DRrSg0tA
	 JRNwSySWj9lpJ9fUzMGnFV/qWyPiVpaXz6WhKzdvvYSCC6/X9cxq/IYicflZZmK/dzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
	b=cLwsviE3MUDElB6sIk58FatT+AZWe3tHkzaPbio2V70gl5IPa38LzEeb4/y4IhYoLOhN
	 co1WJ7KfpLlQCMhm0yL6VFf4bEvSOuMGAB8IeSiMeRowkHzp+AxrehYBgY6TcNmcVwsAS
	 ZjWFOpR6EGbSxi4PGSbL87LaXGItAySt7FXCLrXZpzk3yfshNVofs1+P67DNfRVWBfeIy
	 m6HrPDwBs/GwR2Z7fngXLSjb2f85oihGURQS3wllWUjnXaYG9U3I3ZLiYXPEBmapdvTWC
	 ylk2a5KxjqKs4TCq6YUfP6HOT+Bb6qDDRZEDY5GbTb7CWjyPQg0DR3BUi/Y4cvLMrZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldbvhNB7;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93EB606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldbvhNB7
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so27986961fa.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258846; x=1797863646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=ldbvhNB7Z4eMCwe6wA7/3Qi+puzHTgyaEKHGlC0vBJnTxiJOiYV/p7qoqxWripsc1l
         mpZGz+zQL1Vehbb/bX53Aq6VTdH2rghWhQrdPQHbDDwXouhRnj4Z7qXnAkqNbqtk1Q9J
         +cIdeJgMs58PyBFEgaX+Nl5Gu5sIMZHF6izLcaii+0qGvzg3WSP7W2pcD2EgbwC72Y/T
         gpL4kNyNcjlkTgTPyyt/4BVmRePlpG7REGFJJkn15yHeJRlUczUoH8/PYBM2PmREy72b
         oqam3KcDO09qCxHp19ygchJyoPmMZuJ8q/x/O2ZEBKODgJCPX5eNMrNcTHINsPsvbEDD
         HFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258846; x=1797863646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=wbU4z86ZiDPssnMtiKxFzye9Zts37Jz18AzVqzEqXVDEh3/CdWb0noa3JkgcrTvq71
         nQ2iWrpMMt9GkbaeVsOqO+DQI4xJ8OW6ox97TBAdxDw6LJ92OPwVFNOT4XXjbR2PT0AY
         Py+oSwBwrlfjLDvQ1yIx0V8EwROzSucBe90TRQSGQMQdsPvlKuLlNv8uB0Cs+I8G7lVk
         hUWtlgBFJgxl0mrzkXEtgV20jeU/l2LbwMRYtrihyUXC2Dc2W/G1gLEMsGMMgNkByz4s
         kS6+Iq9Bj8s5tR15i3v0V/2egv59acozrtvsiup4WSCLpXTNZ13mjf2uKLuOi5noeeme
         btCQ==
X-Forwarded-Encrypted: i=1; AL+hErFjP54iHNo9i+W3E3ag3xcqf8ZdkrnCeajOu/wt3pcNn6x/JgywFnIIDUwWNgQKK7MAhxNU7SuHva4m@vger.kernel.org
X-Gm-Message-State: AB4q+uE5tWpuUXwIimAZ877/i2VRcW3u48+CiXmb8Xp7pYA2Cg6lFL4v
	ja8ZODSQe357lii8kitZmq6YiHQXjH29+b0H1ZIdurgi6ShV1toA7XhY
X-Gm-Gg: AZFdTZcMuZFNtf+HkcqufkXF12hHvz/4RPOWMTqslOjtR4xSTAKGTr0uRa5YI1MTBoN
	VXCxxv4lgxirH1uzrzOLfiAnJzc0bNLNjJMXa+IXF8WkiTLZgXz45oCSn00A0JvqPaYXIY9xnag
	Gk0++a/cuZP8MqsG20agid3pXPBFJyU/SnGUv+tJBBgL+soeSbdE+44egTnBZwwR1OoQSR+Us4g
	w/du2p4nadEAbzYEL/3SkoqW8pRUA28dfJrWWmFg43eVoI+z0rv9E9FPdvMjp9tqu56ZzUjKKi8
	504vO0ENUvO5jebaxZpARMSaVna0prijMJSqNfWeHvPRWMggWS7tvT+Dr3Kgvp8PZkJS4PKYJsl
	+dDFy7OyWnDknRcrB2Kd6hJxN3vFlOrqTIii8Q+2CtwnCEsLW/05fKH1DpVt1Zt/CIU6msULPD8
	Kjg9aIxn08jJlsb+9EZvy6JGS11OxPDFbcnKsZQCMGwPOuvRmgLaUgOxUAMfamuZHGSl7jf653s
	LPLbfEZQD3X0DyvTz8cUfjZZMQRkl9016b3UKduF3KfpdTKa+EOHBa8gqYaAm12L8HVuwSO3sr4
	c/NpO51+gdB1PmqFRLsZCIfyTvi++Ei84kSDnNGa7IJAOVeybNNUcjcRHsaZOv7EGRHMQTeH7yy
	RlsEOtDPjwn58xDiPKCZjEugnC6S291b3Qur30jJPhg6txSGlls3SPhwpzSTXL9Goa3Zp9XBxMa
	qHgeVfyRilO7QaVjdmEzhoLB1zav92Vo6dzbX0J1sSCG458OOzvi6A
X-Received: by 2002:a05:6512:250c:b0:5c3:a4ef:df16 with SMTP id 2adb3069b0e04-5c51609565cmr1713707e87.11.1797258845775;
        Mon, 14 Dec 2026 06:34:05 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:34:05 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sumit Semwal <sumits@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
Date: Mon, 14 Dec 2026 16:33:50 +0200
Message-ID: <20261214143351.94173-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214143351.94173-1-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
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

Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
(lenovo-sprout).

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index a2222eb6add0..05fc1e350206 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -23,6 +23,7 @@ properties:
           - shenchao,fhdplus-video
           - tianma,fhd-video
           - tianma,tl060fvxs16-00
+          - tianma,tl062fvmc32-01
           - tianma,tl063fvmc43-02
           - tianma,tl063fvmca01-00
           - txdkj,txdi600yanpa-43v3
-- 
2.53.0

