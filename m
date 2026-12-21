Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=aK8jedPi/LjLoduwKiyQXsfYbj9iIdusww63a78xKtlMk+0DoswqvhUGfEQrifCNimYp
	 kmSCvjQDBFb2PBJJuN+BMUsFM55Cr+t2V6SY4bK6iuUUuQRG4zzMeOd93uuBph8neth1u
	 IiGxSO+4KsMafJqc5D1MhyBejjxY3Igms3fJSu2esXitvo/24TDo2s4AtCa07nertaZm0
	 85zqukybnRkUenSe4HGKulMiSDpFi9gafALIwFptelLkMKGnBBr+NZG4sUq9hmQg8qib/
	 iEs2F+3qIFY1zOWousrPIhcPyzRcvIYOvUm5hJ3KRuyJlYyPNVX7pcNMe51jwRLmZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
	b=NGcq1m3gMfFPIvz3x73s00gP0cmyNZ3DL7/nsYA17ci+OzfsZTkP3g2XogacmynXOgEw
	 ntPn8NBPrzDB9zb4hMJ/bDdqnotWpuiQOJZSNFVWJGpP9SvcdH0NlfZY3SJ+nG9UuhxQ2
	 wi9v9uKbkUlEXZpZVFpe9KZvxKVxJLIihq6/PVKJwv+UcmtgPNbhZgAtssVDwyMp33qNU
	 a7tEXAd1HzkAbDGNJpaDLXNk40wZU6tSgLxkrtobU0l1cxT8CbsK0zgyTWcXViNRH6Txt
	 BpbeyS0R7On+MdRmdlPUGx3oDoz+cbu0CX1Qkz6q0hdY5IC6RzBc4YXjfggHS+qIYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/62B/2n";
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28266606A689
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28266606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/62B/2n
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso20433891fa.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845733; x=1798450533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=X/62B/2nDrA6ymvK8bDIssDHlqdI6eG6dXdw8odFIUc+1xQBv/qF0HadBy9oCKmBOx
         VuYicb+lgDgzK0rrn0FX7LyqwUXrnEyk3G6bUgzhey9fAjsAp3v+vzj3AKTOjCmbmYeV
         ZB2ppvposPtBZGZtfoIGu/4ZpkOa2KJk/CnoeJ6N3BfJQHUXUGr+adehBqliokMucsLj
         Vvd8Cmx/P3yHpqKR/cwMzCbXCyYmboZZabNEAOuofaR3vt7JicWTotDzEsOmHCF13N1e
         3NaAD4AjDCG2mllUZpGDHtFqbSbUDwp3Hwh8+wSFwwxbXnA6M+pb4f1r+wM4CxVcWMLX
         mwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845733; x=1798450533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=XrA3HnesNCUCjQ3C5jS1qApgRX0TLHDhRMu5rqJ66yqKRP9SZAD/Cgn1JgtSZnF/rz
         vh5XNSFFfKbI1gp408vC+h4ZFKDt4QyBAtZnoy9H6AmrxDMh2jS3hbfsEwKHhbBTveIx
         +nIhiVVWbRj/mjs8XOkhHROJyfi8+nBTD+woO8rY8KKBNQHiTYP/MPDqoEZVnRuAM+Zh
         jvIeEQtP+XEijiuR2gTIG7cpIqkQVhfGinARniE/L/EriRYAOXllHtOk7Egrqy6SQdoe
         5chJ99njArA404t3qw/YOHLAbAazPedjVY7TjbI8jrOftPZ2fB5UOEzeBk4/yrChcKAu
         rM9Q==
X-Forwarded-Encrypted: i=1; AL+hErFhrRdo9lZ5xu7S9G+Y4/UE9yRwABDpGcXgV0MDwnWgU8/tBfgHt6HBMbPwIOIhK6Pej8x9u8qgJnRm@vger.kernel.org
X-Gm-Message-State: AB4q+uHjV8g7Pgtloa6rfeVMqSzbHUO4qsKRjsSnK0iXXD4ZcJbbripN
	Pom3WfvwAeTSk1l6JAzTcTnmi1G4sEcha6uEEBjovHlpUt48eoBnkcTt
X-Gm-Gg: AZFdTZfeuy4TLw9ytSzdXsGPaxV23972O4GD9MbdyKhc+6aONp+P6q5EVkX7iE1XIXu
	+Z2a80Jt5+jeMDOF0NQDmwLlxncUQs9i2p2HGFpxQ/Q7llqRAnCv+Nm2V2+eQY6JdYdlXs/WJsV
	YlUT8N2is4hD8TeB4xVjSeFGzLnK/hgdq2WaGTsasm2tfhmjeiuQfwWKjK8ih5GzLJKOmo1CwbD
	RKF18BO0CnM0qgSDaFeNaEie4NLBrGFeYDlFG1WVg4ZwRnskmPg21hw7zl4o4WMeRx6bifh5Vf8
	GiLgqke4jsJYtSZdpWhM38hHda3gmRRB1dWpKoJ9haDdP1M0SrSzXAMWAoWlqvw03P1+FmXK/+b
	I1JmuHUGgIzIJZUohYnlQISMQN0XebBivxWxm0Uvtt4gPJOCRtq/TwXgqqNsGek3AUVz6xhQHts
	/+XVnHxDjkrCTg+1FkiSo8mOTa3Q4YcoNgRe3li6XioIicHOoUZDBd8Ehdj9/No34SxqnD4a7zi
	HC4rUDhFAvZ9T28bRlyxg4O8drcfxC8bA8R7/8foUJVYFnIIEjr/Tb1ZTVurK2eNExSdVH/CqEX
	4ZOI1xTKwOArSYioFGhY9y0uMVxlS9jALhaibqCAEei34FHYBez2tY8DloYsj6aGH7Zz26x4gm6
	CTla4WA4oqYp9vHiCeznAzyqBPwl+a37Bg7uwyRi+p3ysHIS+11lTeBm8zoRFzl2aJQ/FQiHaTk
	apB8bQznOJTu49WTGJ025EY+Vg8v5nAWN0PPFnQtmQt/jhcDo0thXf2NafbIZKnPhVdMdxJGBKH
	A==
X-Received: by 2002:a2e:be1a:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3be6cab3b7amr13001291fa.0.1797845733147;
        Mon, 21 Dec 2026 01:35:33 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:32 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 2/3] usb: typec: qcom: gen1: Leave Try.SNK to TCPM
Date: Mon, 21 Dec 2026 11:35:19 +0200
Message-ID: <20261221093520.3310571-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

start_toggling() enables the PMIC's hardware Try.SNK for a DRP port,
and TCPM also runs Try.SNK when the connector has try-power-role =
"sink". In TCPM's TryWait.SRC the PMIC then sees Rd, starts its attach
debounce and leaves DFP mode by itself (EXIT_DFP_MODE in
TYPE_C_STATUS_2). The attach is not reported within tDRPTry, so TCPM
goes back to toggling and attaches only on the next cycle. Hardware
Try.SNK also delays the first attach report by about 300 ms.

Clear hardware Try.SNK and Try.SRC, and leave the role preference to
TCPM and try-power-role.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 84059abe44a0..9f473175b100 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -397,8 +397,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
 	struct gen1_typec_port *port = tcpm->pmic_typec_port;
 	unsigned int role;
-	unsigned int try_src = 0;
-	unsigned int try_snk = 0;
 	unsigned int status4 = 0;
 	int ret;
 
@@ -411,11 +409,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		break;
 	case TYPEC_PORT_DRP:
 		role = 0;
-		/*
-		 * Like the PM8150B backend, keep hardware Try.SNK enabled
-		 * while TCPM owns the policy state machine.
-		 */
-		try_snk = EN_TRYSINK_MODE;
 		break;
 	default:
 		return -EINVAL;
@@ -423,15 +416,19 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 
 	mutex_lock(&port->lock);
 
+	/*
+	 * Leave Try.SNK and Try.SRC to TCPM. With hardware Try.SNK, the PMIC
+	 * leaves DFP mode by itself in TCPM's TryWait.SRC.
+	 */
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_2_REG,
-				 EN_TRY_SOURCE_MODE, try_src);
+				 EN_TRY_SOURCE_MODE, 0);
 	if (ret)
 		goto out;
 
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_3_REG,
-				 EN_TRYSINK_MODE, try_snk);
+				 EN_TRYSINK_MODE, 0);
 	if (ret)
 		goto out;
 
-- 
2.53.0

