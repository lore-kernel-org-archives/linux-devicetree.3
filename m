Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854071;
	b=4r7lzVnpksTCl7UNi+yEYPHU/Y361f/ckNWCuyTW5M0fqq/FGQW28IwEFZVtXXHi8TY4
	 jPp6oaK680ZB28nZzQKOqmLk55aULWZxeWBcFXAD2LGUCAt7UG+m99JhOIGLViE2mqkTb
	 qfkBKBqSIuOEoHSTbTQCVxijTj3gKDo1Xj5tDbRC8baDlQq06IeD64iRKcKNJBy7HPoJX
	 iO9/4CcpUKnnfO1bZ2w8Ak9rKjRevcQz8fBhyghoqlM3MnW48nFhAKXYbfUfSC9tuGzf4
	 JZ9zt/KMcO8FNg85n86tet2akvnrjJX2eUPV33IPFZ/TE/9mXVL6Eia3lJJNTxJLBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
	b=JS/IZ82OzLwZiyY0fVtUbpfDFKGD1UvnViILxGEUgzlvc2thn9HjyueAmgfTt7xeWGGZ
	 rkr2Mo3kEut4ROCNTgSrtAYkefNBpBgBp+4HA5BTGVkhJfFaILX9P/OSuxloltcBjKd7v
	 MZVwHDCw9bhb97VlZCOp13J9UtsXwFao2pJDBxaXNA6cbPSNuPpwEOL1RPBhnp0GsJwX5
	 62vdeaQE0r69R7rI6JMatT3jpAjy5xadFJ016i/yKJFzLhFlgfDm1C6sDqbD0TD5WLO71
	 HTNdjw5AnGHfYLZVrPGw3s3bIeteF9OyyBUKLpBhzRUUdjrEjw7GnzyqcGOPpij8cIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E005E606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E005E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5198302d38so222946366b.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854069; x=1797458869; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=NXVZOdZXogVOqw6/f+N0BmXQApBtkHFHAdyoTbfer+3+isAklxRYfCUuHsyj1OaVKp
         Tp/3GSgBZ9OaadpDw1w/kxfZkxhd3ZW0sipN3MrwSleugk7X1QBQuW3zpdywjuksjTsL
         /c51RXTm9gyk97mA11w0Zbd+/5H6mQK1SWskrb+9QDW/zVLqrup2qUZsHLaJJl8fRWrd
         cZ0oM3ZNGIQkLwI9+W8e+ZftPZQllDnNJx5wRPnMOidHNp4L4tK3SvJ83wCWpXnNgWzy
         jwsc4hN+HRt46TR4+7fqD/0DPeqh7HsZKbgUC/dsfbAY+23w6MYtvE9w5F85gJ5drgwN
         Hs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854069; x=1797458869;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=I+E+V5CCwIwQrryFuJGZRXyuu5v7Z0f8Vy17Kfwy33DmiHSLXiPZjfKE9huIx18mY+
         Vzh8nCIHJTARaFT22S5QNW2+f2+k8W0MHaJc0atPEA4p3toOeMVYc/mnohRonQP25XCI
         B6xVb0Rdi0fwLCGbEvY4UznC7jhzl6q7YA8vfjmlb7s5QfvlVO5my6zs5bHori50tEx6
         5VwwOn8ObsSbO61U6RRpCkQ9cTbKgWycrDC7OmAYUlbQQ0WriD+1i+9gRY1jrhZbECaY
         cqlCXArxW6uG9iK5kNWz/0Z/yMNN6oo1VMkWnZKy+P2eOMzuuedtJ2DjvToyD4SEf54m
         8gbg==
X-Forwarded-Encrypted: i=1; AL+hErHQ4d8UoUZsU14Vn9lW1teC5hHT4eDAG7EiCjywXKQZZ/Csg+2IroUJWoQUL3HfBMgcLxhP/SrUKnGw@vger.kernel.org
X-Gm-Message-State: AB4q+uEJK5WSaWdl3OQAp8ak8IsEoAwEoTjNXfAtlD2OjJs4nlmQ88l2
	N8hPnAeOjbV99o/TK1CDCWKBv5yk1PxbXBT71reY4191OS1fg9H8MvX6
X-Gm-Gg: AZFdTZenJS6kpoWsoOyFl3H2nuEOI/99jbbpof8gVwxR9KS1sw2zSdo7jc/pCz9Lv86
	orwjh/dSm2g7ekwkd/DeUgao96pXKWmh/ni0Gj1FmJT5I2cd/7XHUNk2NmAVgbTG6PtUXwUMIU+
	uBfoLWlWkvdCh+BLUhMwsuYXa7pvXXxZhh4rROWnQCsBpIph3vF7vYj6j4FcGC8RpFH3kywdMng
	0hZeDavysSHSlaMvluu567vLPt4inE4tF6lzcKNerPYrC+0N1EYyK7XVW1H+E/MVY+yD7bmgnLh
	72u7WLU2Yz2gTWEVxb7BZenzVrZ9M+w7qVHv3HLZA6r9jBxSdknCg3PzQVhWEOKoD4rusWjY9VO
	zH7lz3ANERqGQQlyuW2RQU/JTxnynDLJzAzIlihbcNVXy3Aq9N4XEoz+Wi3DoHT4t04d8ulhuRL
	k9EB6wydzrnCmfbTJHW37oSdzGXcG30Oil/sZSmg4TSR11BqbW57XwU8AEyVc/QhMprjMVddsMq
	QBOIzvarIWaaSYRCk2bellJ+K1UGQam9IeD24d4BWzdy+2mR8oq0fFU+BIrbkwYqpfZGLHjRyBO
	0DrKozobsr27MJw2ATKo2U89EeDWs/MGP8o8DcNQTJkfxtHdO5CbwKnJG5+A/iqm
X-Received: by 2002:a17:906:1710:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c5596606a44mr257736966b.39.1796854069344;
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:39 +0200
Subject: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 7abf830423dc..3733d1244833 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -686,6 +686,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

