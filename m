Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987061;
	b=O6YpT+7RLLQEmT1bKE5I3b8dujVA31Vp+IT2LNtEk4JIqlZK8NujbgRNq/byaGaMbdhD
	 /3BdEOsQ9JRMaM4l8bBKVJiFL7VZ0F/RaLBuAoYcN4xwHWtXTHZOn06WEFXAKkRjF8trO
	 Ntrae/or2P9hepuzN/jTbeySVgLhHm1nAzsNWMjTS56Y87rINxx11X1CTpSxcoiV1JrXZ
	 Wbksw3vay0y7/R1BtqPrhQIhTTfBId1jnGCH72DrElrYbY3FwJWqnewqeTzWuxILYIxK/
	 CYrO8JhhoqsawRv97VhznWCo8IyKAvxDFWsZWrVj3HLhqQY+VGBcMIDVGPS3acgUSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=RTHSEBNsPCzMOTiGmpDeZgAp+TduDEWxkdpE4Y7o/8iFOnJVPuuVofmXAe4O6Bge2mUp
	 ChpaZEFCMr2fDlNbYCwUvwUPea+nwfO8x6mj3GznvirY3T9C9T3WhTdzkxVbBU/Yz2haL
	 qJdglqDKdzEkWkBRuKyYvhDFFa3BnExRzs4Cz+dvftTKI27OOU9G4bqsgNlo1oOKQ75bi
	 D6mIYZJsOFG3HpxCr7Ze31xjJqSGFavnWgcg+UCqKS2R4nqfvbhwCbfArwJrs34grXC3a
	 TI4dSbryCNcK8v84pkmUWbkfO9IJaBdSZv21mCRgC904UFcUTqIhMlV1SkuAP0WMuYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80574606A327
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 21:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80574606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5198302d38so870260166b.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 13:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987060; x=1796591860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=QI9jeM5v9Xx4YGUkESmjsv2K7oJaQPHH451DOH/TZu/XYgLzFfMw+LN5/FeozUIcPE
         h/8EnAOO2j6sJxFEKW9CamKk3+MYWKMKa3dgyyb+iCJBJ2/lefT8wA4AiQwebSn3gGiU
         napaX7czDKhIMjtP4xdfZp6ifFe3zuu5D4xq+7JIgSBcmyab+Oo+NKWPCKutc+hDMzzR
         3UCjY0cLyIthquu1LPQ9lM9JNtr1k8/yRRAcgqg2yTAKYzfm5yBQOnyQaFU9RYD41f6q
         PSK2MgfoZVEa9hIMgKrFWwjkMbDifGp3nV4s10Z1u78GhcC8nLHWBIxOlmbMl7ROxStU
         GOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987060; x=1796591860;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=gKBU2qMNkGuMXhdJwucc4L1qianozEkbL4Wr8z1xnEl8gF3up7hm3gy9R4EUiRckEo
         3o41Dqps3QoxSaXzo9aqY38gx+bCaei2FiNtIhA1ndcp/S34xZTat4CxdQ5AMxj0l20X
         sNoZn97XppNkeSvlDCaJTP1TNH704YVS/6wU+HZZkW3c3LUVhZxqgPJzCHNE/w8vwpok
         Souf1Lqy383xcHePULckeYoP9jjHws/n1HZ2dk1M8eihh1aQWLuLayu0I6echX2JPtYP
         PcIQWEi3pDfhAKEvHOp03fdubU0hPZCdGZW6VLikEwQD7palkJlGEZeGZDt0y90jq2g3
         oJfA==
X-Forwarded-Encrypted: i=1; AL+hErHGe8dEgNWr7E9tDEdDbrz7u6quszFwQ7DOC1ze3LnFI1TCBt+2tyerca6UUBBQB/h+mr6J+wM1SIr/@vger.kernel.org
X-Gm-Message-State: APuU4Z/VcBfiGq3B1xUTw7hZa+yBYnea0DttEx3mJyOF3sCIW/cEA7R+
	0gOTFlVQz7IGxQZGuFVDqPk8N6OedfHurbZvqKhuFEl0lzXbk9+ZzNncvXRJDvh69A==
X-Gm-Gg: AZFdTZcXGMS4tNIRk7UUqTOde64v/LRrqAGG6mMpMgCJ9qMYPjCahmWHdAj9V26Qb6t
	U/rsan7eL/krL7FjF0Rlx+06syT1wWrSZCGD2EXnSw/2UfTifj8EhtTXqVSADFZH83sg92hd3s5
	f/bw1eCsDKlQ5oTWbV7Ggr63fiBlvkOyKI/zLzzYmceDsXXIsKfbSPKglrYDPUIE20yFGpxmF6d
	BHbq11AEK26z/pA6acHOMfFzDY3q9MsO/9rEKo2GjNwM4n1lLAAbDavf1TExG3J4mYfRx834rmX
	6MCq7vh/t3SoxbEbigEsJ+KNAD6pImedV5Xne7B943BtYTsTV2SYA02WQ6/lLiEWfwuP1yNFCJc
	IOtW+CEvfd94E24tU8veqTmAVXfSpQa33LFMSHEiEtfxaSzngSdG0g+8IfBvvDbT/YIR8JBVndw
	dGyBzj6fC4EmA201uxon7hsLG8hElgnSKiVTENYg8EPCva5WKU0Rav8OgyMwI0sXCDF46T9Ap2D
	C1IAg+KoQ/MG+H9S7OJhb235tRDlWQupx+J2s6oqglUZ1a0ZC/OUEntJcx15otXb01HAe+oxwIv
	rbboJ0LM1oV/Oee5QsPZUa0i498S+LlKOcUcc6yBjeDu9ZTx6359zPedGn9qfbMXEcqtPtq34lv
	dbvdnqsGUuMvQWd4L8NG7g0NUzMpem4wxLoQsjvdlL9jqGrHafQO5+2GWbufCffEOTF+T92JY5G
	e5bzNtQvaQFUTVgkjiKcM8uR4y4w6Y2kam3EpfJ0tEF3Qrx9Hbs3kt5eYHHEr/cDuEEtKEiEW2f
	FOvWhcsY9nOvkncth8gnHQOzXwJFp4DHSuiE3qUpRPysV0faxBCsAl4zrve8Z4m0O3rS+Az5j4H
	3USEeYGE2jZ3
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2571198466b.34.1795987059515;
        Sun, 29 Nov 2026 13:17:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1070869266b.81.2026.11.29.13.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:17:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Sun, 29 Nov 2026 22:17:37 +0100
Message-ID: <20261129211737.3072047-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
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

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
