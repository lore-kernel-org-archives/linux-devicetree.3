Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743341;
	b=VV+Qgzc+ZWHoYEq8zrffHHQl9AtyLQzpY8TeUZA/FZ64hRUgh02bUGHt4QJ1hwMyfsmX
	 wG8Nn+3hHuNx6o0qvaTClosDmA5kQJ4cW+0ExRgMfa0M41bcHP/0ZiahOJduhgdZDLJ/3
	 cATu9OcOzFzaaaxSYwElgslsyw2Kr/aQUQBz3st1TQVHS15c0r0wFgimHMpMYCshdCxn3
	 SpF1mWj06ksffC3DFXpU/zaapOQ2P1DAsRWz8Y7LslUtYpX7f4JywBcJEChE9gslRk1rp
	 g0/8gK+oMLgTSR2XE0fkkN4WcM73AiueAEzIxq16hlvrxNTWDFMWB1c1B/vaHfTCa1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
	b=Zr85XYIh3wukoCa1CqvaziQjHogE0Xqq+9mrxFdZdAYij/SJ9Wd2XxAapHTt1WjY5a9K
	 cwVYaMgZTBUC9oMey1q7rYC6UQB0YLLMi8aPcGKOWJREJtKAs/XEZb476iYL74a517ZXh
	 eGxO+QYY1JHZx8wfngss6qHMLQboZQ6lPO5Fu9VxDXlD8+vUkv+m/G1hqB6Y99Z1JBD2O
	 OjRlWulELJHrYGeGfE9HEHBRXi/jdXPzqf2lmJR/a4sB83E8if0KauoRj8lBK2hFII88e
	 sGMplZD8rQGERF74Cb1Y2NKb6RSJ2rc+NFMADZbcQa6xXuN/OJR0IHYc1AiYv8RWOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="keM50O6/";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57023606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57023606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keM50O6/
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so5320771fa.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 21:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743340; x=1798348140; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=keM50O6/j1tnbi3XDElairq8P9HSfX+YZnD78OXKAr4lXpktBhDMhxkV6+MgUqHm4S
         wItYS/p/7SyKNaVwCpTLpqt1XHwIxAWxPFocRMxlv1mK+zSWP0sllT9w8m4EriSTteMC
         gdSk5jtKAs9vhYJ4ABel6mOT3h07TTLhMFLtWHaQ/0zKT9q3KQgD8CLG4t/SSEBylkGW
         jVVHTyRiqEZ1RKq69xhwW/kEixYIGh6YMMEYBIi+0fFA69SpJcLg7TS0kvnx6+fwlThZ
         M13k/JCyFBvucWUpKpgvk6j6Wz2C6Hqmb0DZdd6M6Ev3XUHQdA0WLeEkYYaz2xXJjosH
         isrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743340; x=1798348140;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=BhxTWCqrmkXRzpf4V+1fQh5hiTYTWGxJQgOCBX+ExxAWmoEHtLPBPFXh6ryolTnPCu
         n4zbRwa0ipdzWmbppxSQiOg3q+AGge/qqYIYZ8GddL9O5lC0vzQy/lVfNdtxLwps3MqY
         OHRecEC8kVp+QAF8KJx5paNXFZrO3T+LnXf8LNFUNilCXyX2eNkIH5hvJY7/BJbkfF9+
         0KnePq1AqHaSuMmpMR0dabpTo5U9zvQMGfnVxZ8zW6U+7ClBB+OofPEG9yO4qRlwVxI+
         AvwKBPkL+T+9sBLD2yfwxSjH5knk5hBcw90n5K1B+jxzMh4hYOu6qfEf7eXfNOTGRu8+
         qaAg==
X-Forwarded-Encrypted: i=1; AL+hErGHzne3+QycpVBY9GrtqymQA8IufS9PvFmrUZJ0+5Is9maludXhnQ4/Y7ovDdula3vTzvfBfYzfEcOB@vger.kernel.org
X-Gm-Message-State: AB4q+uH2a07UriOUMV65U9F++NRNrDQeRAc7YnWYwQm+RQ0q6vBhv8/b
	8F830qx87YHyJsV6gijeoUOe4TfR42iIfs3YGxiFH+rCU2iIkz4DAnpZ
X-Gm-Gg: AZFdTZeeuqtvrZAUe8fEyr1cOFSs+bUn3YIqcAjinUMhZwOui5Ou0z53G1gE2BY/d5j
	tY51il6p65b2efUaTRAz65AZZ2E8elS973odb4PckKFnlCyj5TMWXxrUbqjjdAAyyXgkuAA5k4N
	zx3Ji3iRY3kIp5wXTaKXR2DW9nQaO/mqUeiBYuJpAWkY3PGmDKTPeWgfPAwTo0gH3KN5re5mSB2
	0Rm5uNS0xLfDbkJMtafH01szyp7chOoV1IXrB26V0NjXKIMxFHIa0g7s3uUzeAsVZ2ZcEnix0mc
	ZFst47L+9heLvAiSlYp+jmdajy/c2Cq64zupKQWxqsROryQPWHr8V5ibnWKrSwjT1VXmW5LYN7L
	Otb4zJw3AURt3L7hLXwcMmMz1kuFLIedDAIV21DpSnJ5wMbvEC6eqwdm7MvxYOiEy6sRzQkKH4v
	GMW04UAzCzo5N2lKJznQ6kRzn+NB2Umcf1oT65Eq5ZdYnwFTi+/+4FhUEDyYCElV8Wy+rOQVesF
	pXYSRB+sopsK9SFWsgSowjMbTYxBzu1X4uQvhn4G4Bqhb+47uyk8T5RQzd+sv5RFuOeCpuhj8oD
	EySzFY7sqAb13eKXkKZG/XZZMNtNHQJUYmWypQQcjcg1pzXWjWlC2mDRElHeU5d5nX6LHvVm9kM
	M
X-Received: by 2002:a05:651c:982:b0:3b0:29f7:f94a with SMTP id 38308e7fff4ca-3be7d952be9mr6854101fa.16.1797743339581;
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada2e91sm9378011fa.12.2026.12.19.21.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linusw@kernel.org, p.zabel@pengutronix.de, ulli.kroll@googlemail.com,
 linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network
 engine support
In-Reply-To: <20261219123827.0bca951a@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261219123827.0bca951a@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309439.12.16081202466855276168@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jakub,

> Same story as the MDIO series, plus not sure if the sashiko review
> was already answered in previous iterations?

I missed replying to the v16 reviews on-list. Sorry about that. I'd
been working through the comments locally, so it wasn't clear which
ones I'd addressed and what remained open.

I'll hold both MDIO and Ethernet until after the new year and follow
up on the DT binding reviews. For Ethernet I still need to establish
when the RX DMA writes are visible to the CPU.

Thanks,
Fil
