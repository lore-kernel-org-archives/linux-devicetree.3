Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.172.75.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996953;
	b=arnKsz7mRZ4567cUNa6oCwGEF8qAbqG9moO24yC7q7OYZXnQd+C8/J0Z79UZTWlOFH8a
	 GjeJtKeuLaydrS4ydq2ggZZmlktCGhZKtqkYYVMbZFmQR+7hpeuqMbnZCy9K69Wkkipn3
	 zxoNS26c2PtV0uoJkBeo1kNK9b4Uks6SnHA6WJENQolZqNVDzU2C2AK/qG8+o3SXJ00Et
	 iqTg6S0h3f1FqtlraO4+LEzu8u/E6BS24afw2IcR7C1NZBC/UocNme5UcrzrnMz4VXIYF
	 N52f63298Gdu1n7PLT18pM9pVbHNTi5CTD+jnKZgZHqNv2mZ6M89eXsaJFQCqFeBNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R4sLWJanptUA=;
	b=izwmdSqOBlN4Qa3ONd277871aC2fD6fB9s7MxXnzITHiPX0XYUNweG4pYSfEzkXH5kmY
	 W3ckj9dYqixpuLn54/x8jcTEmvZXw/G7oyHMq8Z7PE7JJzuBD5xrVrnAO0av68zpCMh02
	 CKq8SujKO5ual5KOj+7rBGSu0bn8MLUG3huAPYO303V2ygxIwcdvVwKtrJeJD4njwFS0Q
	 b/0/FKr8B1n0x2qY5lYkuh6RSOTw39geTGrd4PxRjaFWkaj5n0p7u5JPpgOY+tNo4hzMH
	 PQCKkVcrUQsCHW9C02JuIkYtQev1LiRsyTVvfIAbStRyuLyJWpXrUzj15sS1Y+uSmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mantly.vip;
	spf=pass smtp.mailfrom=mantly.vip;
	dkim=pass header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=NqygDdlz;
	arc=none smtp.remote-ip=144.172.75.126
Received: from mail.wgnode.com (mail.wgnode.com [144.172.75.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C767C606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C767C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mantly.vip
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mantly.vip
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=NqygDdlz
Received: from mx.wgnode.com (mx.wgnode.com [127.0.0.1])
	by mail.wgnode.com (Postfix) with ESMTP id 4jm9sg4Gl3z3NtK
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mantly.vip; h=
	content-transfer-encoding:content-type:mime-version:references
	:in-reply-to:x-mailer:message-id:date:subject:to:from; s=dkim;
	 t=1796996951; x=1799588952; bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R
	4sLWJanptUA=; b=NqygDdlzceHCPAN4lVipINqP96hfuECurIdIQcONVDPhccQV
	BluXqAnvPu8lbuSPXUi2ZsEq+NTI4FGgoeVZQ/bHNLzpvWYx/KvgYDaSXTc6KrLJ
	8k2ezb+92PQoIieSst8qYOmH1LSvMu05RDTSQg9Jq90ncyxOPmtXrRcLFAHSlvVd
	YKco/L+mw5pDu8rWefj07Eed6gsoOunYZM3Y0BZokhywdy9ncojB3QfPzu1Qq2bD
	NoaW4iyaL8a7qCym1DTAoRtDbJ16AHE8IYazfnGVUE8fXO4hH5ipi4l0R96eMjPJ
	bvQL0gse2pVBhg3ct/MF4jGZl2rptCY1E31MMw==
X-Virus-Scanned: Debian amavis at mail.wgnode.com
Received: from mail.wgnode.com ([127.0.0.1])
 by mx.wgnode.com (mx.wgnode.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id UwA2D-mpoboZ for <devicetree@vger.kernel.org>;
 Fri, 11 Dec 2026 13:49:11 +0000 (UTC)
Received: from william-x2-elite.localdomain (pool-151-202-48-158.nycmny.fios.verizon.net [151.202.48.158])
	by mail.wgnode.com (Postfix) with ESMTPSA id 4jm9sd4PyTz3Nt1;
	Fri, 11 Dec 2026 13:49:09 +0000 (UTC)
From: William Mantly <william@mantly.vip>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: abelvesa@kernel.org,
	alsa-devel@alsa-project.org,
	andersson@kernel.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	kuninori.morimoto.gx@renesas.com,
	lgirdwood@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	pierre-louis.bossart@linux.dev,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	tiwai@suse.com
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Fri, 11 Dec 2026 08:49:08 -0500
Message-ID: <20261211134908.63867-1-william@mantly.vip>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com> <20261210181618.29458-1-william@mantly.vip> <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/11/26 11:21 AM, Srinivas Kandagatla wrote:
> Exactly, I will be spinning a new v6 series hopefully today or early
> next week I can test full end-to-end on A16 including the full tplg
> changes and share it the details.

Thanks Srini, that's great. I'll watch for v6 and test it on the
UX3607OA as soon as it lands, including calibration, and report back
on the thread.

William
