Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924296;
	b=e9Fcgfs08y2ZIlMrbtuetQL73+7crFbgdoaFPUGMdaivGPDTOuGBcgmVVhJYRiTD2Epo
	 lKkBF+QL+ra0WZKfsY4HQ+hMJqboIUC+7aiApLSAcXVsYRvW2nhnFWOW2jwgAonia0/lb
	 w6oqw9Lvz4u7blmRKbmnIc2886DUaEndhiEoyXzHQauoGb89h/N3yO6Zu6MtNF6tHtJCr
	 b3R3m0BiDsiZ4uCG/407owqzaxsUvam8tAyyqr7ogf+Xry+94/KpjyWrOWFuwT18q+MKD
	 OZs/9BheGoLxSQQCdShjiSSbNy6YZLi3z1SsDs0P4XeXjCj0HW6aMRQd9Gmbu5u2DGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924296;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FcehTf7Gih+XF4uEg55siEzubR7QoryfAYdzOKwlHwY=;
	b=5QifjV+EhTqF3XdiMYb4t5H/vdiRY04T/ubKxk7q0cCjcHKdrjUqmfb+K2ZnGHTIdDJZ
	 TJi2qORwJ/zCx4gvWo15nsHIjyolNoXUCOZe2f+2IOxbFPGbSttVWh/3fcxPfqBUl0wov
	 BWCKMbNLiPHWm5qEyCIlPKbcV0Q13RcXuqJ6wJUPUdf3MafkVaoCHMY0DcVZzBt1Ecd2p
	 k9oqpWiH3K7aTgyTbAM16Ft69jXtlAT3eMqt7uxz0I8ucL9eS6aQ78PY+5R9VJXwSfkV7
	 gBuqUAr43PnWWarVjPDWHXROql6qGKQEP0B5z4eAdSn+ca5GuJjgkLJhYYiVspvzD+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cxNRsKPM;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4481606A339
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4481606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cxNRsKPM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2D535C026DF;
	Thu, 10 Dec 2026 17:38:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5498460861;
	Thu, 10 Dec 2026 17:38:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 173BA11ED131A;
	Thu, 10 Dec 2026 18:38:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796924290; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FcehTf7Gih+XF4uEg55siEzubR7QoryfAYdzOKwlHwY=;
	b=cxNRsKPMeDrWcTq01nkZht9QoX6Js+jICK3SrjSCEPkEiF2S9bpGpaWzrQe3QlDxf3sLLB
	kn5ETzVCb73CZ8aARxKXwPEwzSIZ1Doh9pdy4ntqXhXkfnBUG5rBMRnQcS4D1JUQDfyqTR
	/oBKHrtfea8PRwDdY0jiUasuT6UTxbK7qnUv9NHjwjQbhZ1uDZEOZXovbdMwjw9SYbRrog
	9Z7u7yybAB1vuGMvTHW5FEostbnUiPPkklA6yT/UbgmpyBjdNhBAdnHpZYCXHzjINGP7/m
	Jubo2IQtXsfD6K8ZLDV1Smh6f9mkejZ18oNlDwEWrZjyBW28bcKAr5fa+omWoQ==
Date: Thu, 10 Dec 2026 18:38:01 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>, David Gibson
 <david@gibson.dropbear.id.au>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>,
 Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org,
 devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon
 device-trees
Message-ID: <20261210183801.247a46d1@bootlin.com>
In-Reply-To: <20261210164033.645863-1-r.mereu.kernel@arduino.cc>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
	<20261210164033.645863-1-r.mereu.kernel@arduino.cc>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Riccardo, Kieran, David,

+To Kieran

On Thu, 10 Dec 2026 17:40:31 +0100
Riccardo Mereu <r.mereu.kernel@arduino.cc> wrote:

> Hi Herve, all,
> 
> A data point from a user of this series.
> 
> We use addons for camera modules on two Arduino boards, the UNO Q
> (QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
> that adds its camera connectors to the stock mainline dtb and exports
> the same symbols for every connector: connector, conn_i2c, conn_csi,
> conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
> IMX577, IMX296, OV9281) then applies to any connector of either board
> with fdtaddon -t /<connector>. This works on both boards.

Realy nice!

Kieran, "The future" you said when talking about addons at ELCE.

Hum, even if the "future" is not fully completed, it has started :)

> 
> The one piece missing was carrying /export/ symbols through
> fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
> so the exports of the connectors overlay never reached the merged
> tree. I added that on top of RFC v2 (2 commits, with a test that runs
> fdtoverlay and then fdtaddon):
> 
>   https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883
> 
> I know v3 will change the implementation a lot; I'm happy to port this
> on top of it and to test v3 on these boards.

Yes indeed, I am working on the v3.

Once done and sent, I will be happy to help you in rebasing your modifications
on top of the v3 if you need it.

Thanks a lot for this feedback and your tests with cameras.

David, I think Riccardo's use case makes sense in overlays and will be 
probably a must have feature when support for addon is available in libfd/dtc.

Best regards,
Hervé
