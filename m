Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055412;
	b=tKXs9d4U2DmxAmFx5iYox839czeQ5GqxZpUgQj2HSuHG2SDs8ol5xKVpA33CYQO/Fcth
	 kRcghAdg8QENqaCfh/KVbte+oqtdo4cgzFNv01ButLnWK/8gtqyR367KIB9Pi4N3tWPhF
	 v8Y5c8cHoh6SJ8nLdE6nzdEcYO9bjPnhtcrvmDyQxliXBlqIyNEmIEuAtMKuCk2rpofdK
	 HefwGvVSGubNDxkzca8T3vOdDum5OTxHZ933LEyPD1op4lfHM1FHTT+iPpfKHjlPxv0a6
	 zPfGV7b+MZf+t0VvfV92sx2w/rHhGD9na/mElum31+gwi9Zang1rEytyKmO9JhhiHSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
	b=i1acFadUDgWU83xGhRuqHqS7GY45Jv4bWXCJRVojJbk5Dbi1eWAY2fIbBGCX6qI4+Dms
	 Qs8AL1k6m4q5H0rUY7HjKAzQYRXQLg+BcRb7S43WtcIsNi1/Y8KWYnmVDDgY+Y6iC/hy+
	 BKkyyfsa2xIrkAH2FlKdwSZg6pH7VfYWEeDh7Z9W8tYlKDJMMWaK+IBKF/M+IzPCtnwtm
	 XR+1Ol5XYUd9YO72XY1SONbvrz96Z3cz0vkrciLJvX/3Gw94GgUej+0kYEeWICTn1nxou
	 81SOV/AbE3GoYnHkZeOB2C3lW3y/PVRH4W1h2VCOu6UMZcUhi7AVCsOYRVfTwmsrmuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF22606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF22606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ab4354db11so105377561fa.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055410; x=1796660210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=NmytAgLGADC/q0IDQP7ttOY0C31K2vtMtj//525xL/AICxxhWWs4rsAG/atQ2SLM0D
         CpDmVc5ditz+n9pA6NN3ut/yp9cAqS4hcgb7cxYvg3R4H+gHWoXeO7jSXN3MHaJGimxz
         ucr+AOG+Y/iwnU6HaPKlt6MKyAPWqee90mX9CFjpunxSV4+cYZADbRQ6n5mNmIYn28fS
         567l4aDC2gcVdi5O5RibT9a4eUIA/Avrho8oeWbTuPrGjVKff5MUVDX9dn40r5hAeGm3
         yqo8m1xd7vM0TKh18+KVwkyHuAVMVkHELIhDdFNSns/TAol9/tJBexMnzdmYCc0vAv1q
         3jEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055410; x=1796660210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=VAnypig2WPDoamnhqWDsIiDO/fkEuwgVOsKvTgQMUwK3miXyqQcGJJ5wyB+sU0grVI
         iXLz8L1iN7XVVKUrH7usJrgdWVIYteNaE45D1qqLKbZSDOK+2TdOUOJW9Dsroxh+lCt1
         kX9TxdiAkARvtbyJDWKL3IW7aIp1ZtdJwu/94r4/OmKyB/ILGXoH4cszJ7Zqh7Ktdzb1
         4P6M81FaOdV3A65DljuZFen+flinX0XpM0teGlsLvGtNEXJXKcJrVTmRNdQflgl9psVN
         LjchVj/NJnDZ59GXQYa6YFsjcgzUteOjPlWVkErxyDXHtI4MiUEioeDg3OGMUduNPCNz
         RDxA==
X-Forwarded-Encrypted: i=1; AL+hErEhyi/3xUetXl4wBjILlAudKmjPIqnCAQ2WDvfBunbqwpbsvcgPt8bmlKmLX55q1SZq7/VHmuCXHPxL@vger.kernel.org
X-Gm-Message-State: APuU4Z+4NW8fhQl/vPwoLjpqq2o2Sjv/ccNbMziqNoE2wcNTl/MC0Clt
	HsltaPGdRAw5v2Eaqd0YVeCuZyxprYupiZS94XEc6QQdmyVwFfuQ7tzRqcwaLJZn
X-Gm-Gg: AZFdTZdQackVEiLV2/ZjY7q/Gww91pvy9TSr7vpDcLNrdskaIhYgb06N6CisXsL5VaS
	KdAUF8FQvfZ3QXo7UU/NTpFnMjTLsIPlTDSpKfRhGFlguBjO3hW4zfkF8sJZvvAiWSFZ8+u43S6
	IFQtg8z9Vo8rxXzDigzQIrZuVpQioc/ckoaBaFnZNddFcLpMg/Gg7kp+Ds/MyNPTasrAq0SdbhH
	KgddCeOsGky/r3L2FJ9dSSjUAvAk1Cl+r5bnZBGHI+XGYHt33T8gY73CaJrrj8v3LgJLyH2APM3
	c8Yqq9nbBYIW8GZX6i5wu6a/zLyjPDW0VBQgKm5s+o49Q1RRSCvN+t+mUHszjVrTKtfVUmtIJg0
	DhWv6qEdNgFmZzmSDT8LYPz/k6n4C9jCSyeudjJlTf2ykZxsOLIbKkYrY2BFHADho2+8Pv7fPzz
	g1rkBG8i9LLaNALcLx/iUr5plrv7tsQodu8QoFS7uQI0AcqzWpCQ0pJYdJjBnRc86vE+mxuZxpB
	qVL2AQCyjtEI8rTFQiaq8JaH6FIcc1xqdAEKH6jwc9ipdvegxCWSJUd5JeKz3MFR1D10fMwMJcO
	CUBUY2/hdNAtndfPuy1NHLUdLFsrxGXHZHRqz/vx3J46AG/D9KIcZUecGXm5kKn2tRxh3850zoU
	Kt0bXmBH6e6waEElH83Kbt3GreeeXowlxGy85sZwm+Rubh5l+7EEpmx+hvxNmEPvC/blmP1jfG/
	B4EoJKl9ef1X0iuSUbjQL0tlpINksOU+I=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83739731fa.5.1796055410290;
        Mon, 30 Nov 2026 08:16:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee572sm85462171fa.10.2026.11.30.08.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:16:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:16:34 +0200
Message-ID: <20261130161634.1162156-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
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

On Mon, 30 Nov 2026 17:11:33 +0100, David Heidelberg wrote:
> but maybe that applies only to the pmi8998? [1]

On PM660 that bit does not exist. The driver writes 2, but the
register reads back 0. When I write 3, it reads back 1. So PM660 can
only do 400 or 800 mA.

I don't have a PMI8998 phone. Someone with one can check it by reading
0xc052 after the driver loads.
