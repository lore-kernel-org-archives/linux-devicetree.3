Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798485844;
	b=HpDpr6CGbrcRH/livmEqBmZ1k1gM/rMeDV9Uo9Kvyce0RiH1re50gCK1XXHaYviLIVIm
	 d2B3zEZ/tPBZGa/LG97s3VxRJx3V3BguEqRNOjjTrN4kFVF9IU3viwcmzK8OKX7P7N+E3
	 mixUvb9/K2ny8uq22SDr0A19cyhyVgTbVZaoD1BvWV3NJaOC++lOmn0ae7+CT/CWP3Yx0
	 dk58wXOC2bWF1xEbN7vnkz+RKGkXSmMIxVnicE+ef3zmgrinFUC+Jx+LOA5ztbHzosa91
	 CCOlrO5SFdXlE5Ki3upXseSdEo4Nyas+RK/BVD93zH6H/lwBuUsAUzfh9GoCbrWTD7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
	b=MaaOW5UsgNSdV/PQ2QkDB7gnRUNepsFMggYYu1UGFr7Kl/NwBsXeu/OMNkQriRVyIMSY
	 TQvDRjpxU8eThfjo5JcNzoO7sVghxsJnJzJnoPOqVbzUugy1bBr8ebCPZFfDRkpz4w55B
	 4YIaGEsIJHu094kA4aHC7kSQtUNsWuSDxMXHnz5d9khVhPyGlqcNGb50fETAmTHWxV5kr
	 TIqQSZZCVsI1mKC/as0CAJ1/oc87ZMoHgsVrtKcD52Un94WUw1Sxs2r8Tu+TMQShHGXe0
	 TtufMbP4dLL8wnpqun3hP2pwACTHvZm8d/a/yrDNCmQ3Q6lxbENSOQa2t2BpeRRNcLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H6VgmCto;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8010606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8010606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H6VgmCto
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7d5547177so45928307b3.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798485843; cv=none;
        d=google.com; s=arc-20260327;
        b=GwfXsYTHPwBdAkDqveHxxR26PnMwCWNnxweKu0he3reYHsn21LM3M9gz0DKU+obgHV
         8vLsprfzpBmqHV14541izSgw7pPALszhySiu6gVTs0V3vaJml7B9GN6idncVHwMDfvFf
         yfyWUoGVOyilUj2AXct0r9BtYtdHRIZIbV+Qj+/ISB99uAZhTf8m9q0gQ28XxcjC4bXl
         zeoT5p70M5meUEEp5WEzdjeSjT5HdF0/RK47U3Z4ICIsKnEPuIai+NPxtdfrH0nWIg98
         VDGzOwC0dRK6M0Uftxn+L3rxpW9z6qgJmZpuj73ssQBAHO5cI6WfJCfWfDOd6d1U5KCc
         04BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        fh=+EHtf2yK9llmvwN2QhQBfIdb+swXFIxmMbWuAaYZ79E=;
        b=qc1R+EvBYylw/vB+iVaRTwVr2Jq9/1aKxOJAYGrcrT7rE1VtyLajTeWFOei1EWgTOB
         FxH+1C3m5yXYoESh9z2RvWg0la3Ty5QP8YS8LcqB9Vl7HIZxRfIj7O7atf0sUZJjbgO4
         7FT7yvEwH1duTd9fZEVj7a5Zs6EhvSuCRiX1vrRRd0LJu07zDOuKKcbf2NR+akH2wT3j
         fjzWtGSKOEYp06bUR4XlQF3Rqpu1qck5ifjKF0+0GcyA2gqx7VCJywHcyGIQcFrFxHZE
         exVX/eqyxStsSyeCFIbWnoI2en/n2xTPNDMYxiEtGBN0+VzQNZw/tuCRsye8YCv/UBTQ
         +DBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798485843; x=1799090643; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=H6VgmCto1rTSn3FpFYDatiTq/TFSZFDUl94uPcyUSkDg4QWPbtk1QdHm0R44zvhb9M
         tSWmiS8Jqo0+rOEjEyM3E70wTeGp9/F/82seIiEkwZjrs8MvM5mdy/y7wRlVoClPO4aL
         9N77QhUH9Gyz0zllKmc58X60gS8qfxmelg3AkdpRb4ZO6bAFjZoAT28iJlEpW0BEZFzq
         MKHOqnej37W/kOOftkq/SzBrgf/QUv8sOOJvE6itBMHLqqmwppPSyks32AzkMsS90CvZ
         //5EYKZbD1uyADUCgdPANDWnqcf1oUIkxFeJbBfltuClnByGKHDAhFi08qlVtNim4piz
         tPug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485843; x=1799090643;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=V6HLM4lJqQHhMOKVkAsyZYT4lj6sHW5cDm1Gpkhl9BdRF1UxWvHEUMg+cQCJJtk4t7
         NDRYFRCSMaQklV4bg8wS/j7Z7PYfES5LLPinpKco6VNLIbokygHY/OJHOrww9um514eQ
         /xagcaY1cyLvd8SPhtPwd7vAiXdHSbIxKpaGgKhlakUUobR6uTtO3PO8Ce6C1qGoTCVN
         DRuw82HsQnKsIqJX/xChWC+qoAptRVBIy5aJ0IdZJXC6LwsocDYuD3aNYGZcOvub8KVf
         t+6n3qj4doE8ZHygtIBSJu2n3jzw9h7bRT/M1Re6mCUgF/PvTaZaFj+0JMqND1T1zXlw
         Os8Q==
X-Forwarded-Encrypted: i=1; AL+hErEoe19YT3nIu8xaPLgw02uZlqRoGcyOpQ4+76qOkytWLCODY6aXGWacDjcqhQ+xh1jWrRdIqk7++qX5@vger.kernel.org
X-Gm-Message-State: AB4q+uEGQVzkHpMm5SnuNB1aU3pVG3SKA2uQ8T52v5r84j1bne46FlGJ
	f9RZpXF5XHEUVtXd7t0HT/vpHqVXm4T34Qe9IO3nTtGNSdYzeI2ZrbMUmiqsV74ZpN0FQWRfip5
	SGOrwLvVrpgz/bFkbLDVUY6nOir8AEpxSoXm6+ue4/w==
X-Gm-Gg: AZFdTZcuhpRB5VArFAsScOHx46WUjoZe6Hg6RdcgtqSEWJYJiAXqOcZ4KdTGc9TuqQH
	yqmXBR4pzAqdYrdBa06OwIP/yNSEz0yfnnQipO2S/8Yz+wha21Gqa6dbyVjm1X2DVdHnFneWqzp
	9Hy0GV6b83MlguBZI+mhA/aS6t0i/AkTx1QIFFB0NbP7zMMAZWBRT2IrKMUIwp0onU5M4hojzZM
	mWW7QpoLc3AATR2ysKmsAVw8AaSzmSt9AVfjVjj74HKhoectk02HAVr6CKTZ1CnbibS2TsMxLpZ
	xX18rf+viaChCxvnYqC6IUUCqhbt0LTUMJFIPzZ41TaTfcix6Ltofj8QbOcJL6ar2wUZIAFFP72
	l/abjDElBakdSzL+W7H2r9hRYC0xNkPbZcBmUTwgQNPhRtlmHtjdAqC5n1gQaPo7xCWikjNwWt3
	1gK1qRu68tmU1gBM0tNDwrH9eLw1JVowvr0YdN
X-Received: by 2002:a05:690c:ec8:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b9193bc6e6mr47513937b3.100.1798485842804; Mon, 28 Dec 2026
 11:24:02 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:23:26 -0400
X-Gm-Features: Aa3M54rzL2pOmHXShGbMzJwD5WjOLSeVWrDuLs2EEKX2UFh11H9uKoMT09W3h80
Message-ID: <CAPGwodqfA6Mszidym2qnpsL-BYqKJmaBkomLjZ-md4oNU-E+=w@mail.gmail.com>
Subject: Re: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
> Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> Chaoyi Chen confirmed:
>
>   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/
>
> Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
> against the match table, not only the RK3588 compatible.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Assuming Tomeu is happy with the register being defined in this way
(will have to agree with Mesa):

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
