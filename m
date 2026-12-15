Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329685;
	b=QAuhFpq5x69GjGr01FI3vIu85qnc2epRooVeOCYrFmoi6ejbqVs2gdNT9D9nI+liUy9S
	 kRzpTRde1226ot14DWANmeH0wPnbZ0V8DZumy6XNTU76D5iQR9K0aSUpPUazT/+eoqjMa
	 XvrZUXcFHKT9bwU/iKVLbuJEkIt391II8oHMcKbc+ZrCGEu++j4UgjxEMw4acPSqEw3wF
	 ncs390GrOZIEU/fULqZ2Pd86y3e0Tsv5b+RqG4TMsMnCPBDrKGtfl8rvqp+oXY4d8dAuo
	 CiPogsYaRaVd3Pq3GoxHxaW8W7i2stvoragUjoaVQHq0YH3vIOgllWPomZcvGDvhvIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
	b=dRvZ25IJFg85TsRB1nnI8TUxRUCZl7ABJjOitxGcR/cO0sPFC3gMlFaN3aULqKY3yvrq
	 5y4FtT6K2wo098QsJf9Wlh3eUyYZg8begXZCt3K1si7bLNpMMAgcDu9lfGmf/ehfT/OLw
	 Pz/TIFLUmpBSjmTE1Tgamj+B7pDfKvcqiZfnt/DiGfedQy8qLP2PdtV4+ZtkBqmAPQEjJ
	 Q0xZLRqFt1LBkxiQuO/ITBTPpicWxBQjSXB1AI8f/OzbafZ+0wbTytX4Jd8e9vyJs4GLg
	 TOIMMbYcNGX8IPPrl87lxaNb/TLe1QrEBvCMlOmfDxV2W8iup+njV/cTKRK5mgMH1Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jD2byuXO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD23606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD23606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jD2byuXO
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b360828905so5148957b3.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:14:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329684; cv=none;
        d=google.com; s=arc-20260327;
        b=ATcmyvit37ajqdADIt3v8k0bxlotrFqJIFsZBzkLsKAc2gMa8etD5P/kjQSjeIVefx
         xGXdMgk8orUYDenUiKfZfprwE8sRa61641RTAUvoQJItjV/HQCI0JccQs0Nsv3/HrCu4
         V81M0hacsh6O8ZrXSXd0QH762iLcC4oGvbREWWGrS44wxiJ7Afz+LB1mnswQhH6uCDG0
         VMEH23ilyitPlDB331k8J0zS0m9UtQkHr6YJxuAFsAvwhuZXFOncUNn/QISXI9IjISFh
         VTVMDlJwIPEF8oa1/plpBtwoEWtcfO9LOTGPUKeHARof8YbMgg8VZdOdd0ZbR4w1zWJa
         aQfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        fh=5o1B2+T3DMS38tPfs7sT2dNcjoYO3IYVB8xc6XSJ7FY=;
        b=rLkdYD5r7Q27vo0uMFACOIe8UUeRc7761eteTVPQv8Gn50i7LxVrs4Jn0mbTKAz2NK
         8QfHSF+C7mFAKKRalLPrRwHIgaHXVXRG3MkPVqKptQuuTbwVoYJxbCxjh7J8+Wo4VncP
         L69KUB+bKBM+F2dhLjoHsaCadDpFxRqHsB7CCstpXzjC5KoUyJgqr3OzSBSZ3H4QQRW7
         4qVADKgyCHMTqhNuCs3qpnMMKGisnDGasURGI37nZoB3BvYMg1cZgte88dxsWhqlenhQ
         AnQAjz3PzeuzfpdAa3KLA/OHzkjc8RuaeN01zILuh0MMUpZQVPVITlqzV2youaUh/R1F
         7paQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329684; x=1797934484; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        b=jD2byuXOI0c9qbXnboNOtRZ/BmOJGu17QuAqw86DAMTG2s0/EJqpOeX+xz0Eu3AQpo
         4NWwSaKkctl7yftR09hHvUo/AIeQ0Tkr3wW4OaQgIbZWdS97G79y2zYjlQw4aOjYCSbK
         V7kR7ypxQUC5o2YJ2uqpOzYb+mWSM2qE6oyukAqWgtJxUZ0B6AsQf++f/0ie3wq43LC/
         aZ8jwtEHw4qzlkd3a33oIEYmKRH4JBCm6JGbtOkNAHfpeOxzGms1TmCgduwJhf05UZI6
         6QuQktt8d1sO1g/XjHJh1q1bNp8aAAF5SbP75+6TZ6QO2l/+xRxDur+Hxic8gwenMfLJ
         EVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329684; x=1797934484;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        b=goYhQ/b42sqr5MEPJ47mXFctR8U0XTMGwfWMOG+n1E6Nbyoo7xQZG+Z8q7mh94VmUX
         HDz3rhcUcEnjnTrPTocimgCFjg3T8EKVUk5Frz+KVFvm9INNAwXjApkX6UhhINaRvMb0
         K8dYdzd6qSMBpg5uGAyFhZm6wWNGj7tzIAHlOGV5+uDGFaAObPQkhSFNoa66L3IXb5Ju
         lVO31cLuaTdotPUhYiNL/V+K6TspynDMoNbvtybow2agCXsWVstAxYxYDvGLuUMr8+Ej
         stY7XoL3sB1jX2Fcz1qYFiv5snTnctS9UbHTGJR8n1Cf11LNSCFQBlc/XsDuEwck/Sg/
         hIpA==
X-Forwarded-Encrypted: i=1; AL+hErFfWRSumTnPcKS7odhN9PgSVAlET9NZzZGXUNuWUEF/J9M0E+pzSHjB/UYCay+wv6QnhqXuKViXw6lL@vger.kernel.org
X-Gm-Message-State: AB4q+uF1fNRsXIluYbGOZSChEzKW+mcd4tPLUudaTTDlu0gGGyUNQJEI
	s0mIsAWK7KTPFW3cLAdjsKJq6VkW/Z5T4MVN6KJPjMMr8lmNL4RgDRkTR0YA2jRwl05B5IPwp61
	0Xb8aX8hB9OVcs40EOVZt6VSTVTTKwWgaTIN0
X-Gm-Gg: AZFdTZfwnGmvlFXCiKdkV6OnUVxQd+9DSy89AdLFz4SaHSG33iCtFveDkWyWk80L2P+
	d+LfafP5yv0TokyIBwxhdwlm4c+JKJFMp97G0Yhw2eQrlTnOrl9NkW0Uq1/TdsJb6GvbyNQAvcj
	keVfLNbFjTWJddijiunmg2EnioKuSUkRvlqujSgxJRV5whBU/ciPrbJIdyUXhYc3kkZTWsruky4
	REJKDKU1sAttrehE0XsdkMkKc9qlSttCEue9yS5HbU/bf8xn6ygSWCDtMAs4FnlGzM4YfK8sDch
	eRKuAAn3Ry/jzRP2wSViMe/t54swCOS5YSXb1TBqLbRGTPgbI9qcKluqF9yMUdteliiZkMfTLsY
	qezdyT12lVrYSmBLEntY4B91MYw240nJ62q/HgS3Xmj/t7JBtiH4SigpJrh3Q7mTwtOK1FPClgi
	sxV0bZHUWzqGQse/3WVLs4z3/f3tGOqTjLtlHj3UQgVlUQNHbKth9xqtkY7hN9h5EHQ+xekT/rP
	I6HHKjnis7iCne53hwRIOXjv10SxFhviz4OI3X8kA==
X-Received: by 2002:a05:690c:6e85:b0:8b5:f36b:e10a with SMTP id
 00721157ae682-8b77767f617mr37886287b3.57.1797329684275; Tue, 15 Dec 2026
 02:14:44 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:43 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:16 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:15 -0800
In-Reply-To: <sashiko-outbox-267508@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-6-a301d5ab45d2@gmail.com> <sashiko-outbox-267508@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:43 -0800
X-Gm-Features: Aa3M54rGZG_26_WqT_R_Ac2HrKDddDc-I0FSwptw3a7qOy_yYHk9H-uBY5ZTSMY
Message-ID: <CAKb52UR2uXUoSd4dKheQk+DANktZjDkBoCa4Mhn4SJsFho_HXg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 6/6] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Should mt7620_get_base_stats() also populate rx/tx packets and bytes?

Thanks for catching the missing base statistics. I added the four
traffic counters using dev_get_tstats64(). A netlink client compared
them to RTM_GETLINK on a WE826-T2, including across a down/up cycle.
I did not run the full stats.py.

> Should checksum_errors be excluded from storage->rx_errors here?

I was wrong about the hardware passing bad packets to the stack
with the checker on. In v5 I traced the marked IPv4 UDP frames at
dev_sw_netstats_rx_add(). All twelve good frames reached that point,
and none of the six bad ones did. GDM1_RX_CERCNT rose by six.

In the updated code I kept the hardware errors in rx_errors, removed
rx-csum-bad and made RXCSUM control the GDM1 checker. With checking
on, three bad frames incremented rx_errors by three and none reached
AF_PACKET. With it off, all three reached AF_PACKET and UDP
InCsumErrors increased by three instead. In both runs the UDP socket
received six good packets and no bad ones.

Thanks,
Gleb
