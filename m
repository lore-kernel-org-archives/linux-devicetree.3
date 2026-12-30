Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626393;
	b=4oF2Q4K4c2yGfyZHPudcwsDs4EkId6WboKT2x3FbRk6BC3M9/x8ystPAE8QHVsfR1c7Y
	 CH7XrM2Si7bVC3JFX48WwHeR/a+UTfAxZeK/IFuauiSUkh9lKNlBAKjkgf/Bl3CWhmcdz
	 wSK4LuJf4fOyaJJ+e7c600W6+KmuOlQndbOsCl3JHnZ0F2+KqkTrbX8vi9kAwQEe3YB4q
	 LFwyAjgnlXun7IMFygUo5NbjKBtN+cprrbvz8rAROAwXg1SKWzMJkAiS2OJUzD0pfmzES
	 TAN61Wv6smHJwWkn9eCMMsG+pMYujHMzAlFOoqULZrcZazTorm6g6f5sbW1E1ltYl4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626393;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=0Zzjsi6CvA/jwtPopDv6AgIvtG51QAVNjC+uZSDidivzWun6AQ0dvFTDlctCq735KM2x
	 DRKSFr1cfq2A16nU58sd1qa58Z9a8T32nVn9WQnMmLewB5z3yknModRB+Erjnvb61Jgi0
	 Ip+2gZAoNT5t1S4wR5+OuAUd05Tc20BloQoOevCgLWaZtrN4XboI3P6nzW+pnQxtezpU6
	 h6luQFUdNFReR08/yjhOa43WyoAI9BcQ7n41E5NURp/0elzyZtkwES96CvPXuuTPyKQDj
	 nlGaft0mkHXWNr63at1syVBClNr9cElIUpw41EaPNV7U2LwRKYkqhdPO38BEx2PQF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m4zD1AkJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0BF606A697
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0BF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m4zD1AkJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798626391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=IkjKdAvq8dmNiNOI+6xOqk8GGhM3zE07BwE7YPtRBSPYFKiForcSeuGzP+0phFA2azrn7+
	RoHDxvA1bxeTOQaEFNGW/TZKhpXXYEfFtXs6GdCzI2Z6n7NQtzREl8rziUbep+/Y9stei2
	vQPehdLnrn2ghWljZONJcVI3tXpRvP8=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-550--pX8nWR-N9KNhlHYXUI9hg-1; Wed, 30 Dec 2026 10:26:29 +0000
X-MC-Unique: -pX8nWR-N9KNhlHYXUI9hg-1
X-Mimecast-MFC-AGG-ID: -pX8nWR-N9KNhlHYXUI9hg_1798626388
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c56be381570so657911766b.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798626388; x=1799231188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=m4zD1AkJ5vW9WEEUnoAxjIO2xsyddB/bNVhqS2RbFDofrHhQ8FixNegL4Za9EkCv34
         Eb5nvrZWu0/Yl8XzggCDqumERFWDtWwRw8HOboQwDceJcaI//B+1NarmTQTOhP1G2bdR
         CYNeABHj6zJ1kpsL+7s+FoiuR9ExKuZmxFCF6kD5fcyInkRV6XSnL2aD9YP8I/xeUeEz
         KgutRG/DtMG2WdfEQPmQczHizIHLyhFtREkCqPYhDohlbRXbMgq/fY3GYYVDVkWRPRVa
         47L2B3kn3NgOPzspYdvPIGsxf/UFkaHdjH0gR/jKgXh5fF7FQUJF+mb5P3eSRlv8YYVn
         zoaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626388; x=1799231188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=s7m+CLXi+YCLrcfDo3bpcl0WbFQRCz5n5ZZ7EUlNN5hpcvXCMO4sKKEf3tAG+BaiG0
         Gly+o1DJ3lfdmDMiMlL9CgJL3LJWwC/IPJ9BkqSlFRfAnk7eOiq0GrT7twFjPqNrpZDD
         WLLOtzP9pO0GeH115aO0rj9Mgw/h0oi/db6Xb+ka66BH7nf9tLqZ6FcTIhhvQIyBLIY3
         I5SOhwUsVf94mrWa2HvNqQx6x1gzZ81aC+Rb0UwInPT83WuI/IRhnWQyMS3gmBGWttHE
         pJBZLOCI5TRT7XrQemuPmm8pjh78JvkM8Z6r+JXfRsQaYMGVNbnwC8lf7sXbFnuia0nv
         FQTg==
X-Forwarded-Encrypted: i=1; AL+hErFcS22Uw6pT5vEUPH5xc//BitU7WlHB3Ij4ug96jjU5SY5soAOgBLUsvWxUqbvgmRtL218O7imZN+to@vger.kernel.org
X-Gm-Message-State: AB4q+uHNNa94DMV1cc2ZOdPfwQaQoGXf6mt7N66hK961TOzsAQXKlwHb
	mvYj0ndHQuJBeMgwuaOK717defQFBMiK4hNZanaarKGURoUzHvowZQzEPsQUrpLUDWcM8G7RoT0
	YAVgXwwjhtUz1hORwMXIhkNlL2jd59mOyJJTBkgk1wIbEJGM9MaG1YDSyRnawYxM=
X-Gm-Gg: AZFdTZcinzhhU8nnI9SL7/8R5sA4ixbX8IOhm8GIj3aKjEW6ZGr5HFq3n1ZE4IhE8UX
	ZQaAEJtPdCDtzBhsXJLuy1yaKbQJx43sio4lyUxJWdc2bWQWGzFrur6j+/FyHPlMMYU2oauCPOW
	QoEkEGWzwo/OlYvlGmC/IsfLoIAa4l3Qd3M+eUUefCGqa5c5+1RgnA5ixazgh48M34MR0t0ztbS
	gsfDHFPUvsRhfaogiMA4aikyvkN3zZ0uLPnAXaayrr2ya2XeNgZk3NkJ4kNcSH/APHZbbrjcl0P
	5tHOZy/3WReX8hBJnlFHkSTM87YNUN3BU22T8Rp5XKu0cKpAdMVyHot2NhxWgSjajxcBv5bT1S8
	8nKrM5lXWa5hbh5Mxx7REBgegNB8Lnu/Nn72PWN0yV+j+om/roXHgBJhqFvjQOhIpfQRnJ7eYjR
	a9uf13+7taTAJPTvB2R1bZDE3oK5zB4HvsvaRyjJyk/vGBZkr5k5Fv8+5GTd+kxj1ntxbbJayqs
	w4HG31N8KgS4JJ4Z5/Aia22dbuIX4jRCRHQyX0VYPu5+zJViIKXEPFgm9/iww4BWQ==
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520383866b.5.1798626388063;
        Wed, 30 Dec 2026 02:26:28 -0800 (PST)
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520382466b.5.1798626387681;
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm992021966b.10.2026.12.30.02.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Message-ID: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
Date: Wed, 30 Dec 2026 11:26:24 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azLf3PPkPsRtY9p5@inochi.infowork>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 28/12/26 23:17, Inochi Amaoto wrote:
>> +static const struct phy_ops k3_usb3_porta_phy_ops = {
>> +	.init		= k3_usb3_phy_init,
>> +	.exit		= k3_usb3_phy_exit,
>> +	.power_on	= k3_usb3_phy_power_on,
>> +	.power_off	= k3_usb3_phy_power_off,
>> +	.owner		= THIS_MODULE,
>> +};
>> +
> 
> Shall we use k3_pcie_phy_ops in phy-k3-common.c?
> 
> IIRC the type C phy and the normal phy share the same backend

Hi Inochi,

The backend register init sequence is indeed shared—this driver calls
k3_usb3phy_init_port() on both register copies.

The phy_ops themselves cannot be reused directly, though. The common ops
operate on a lane group (one mapped base with lane offsets inside the same
region), whereas Port A has two independent register regions (two reg
entries 0x10000 apart, 0x200 long each). Additionally, the common ops only
implement .init, while Port A also needs .exit and .power_on/.power_off
to manage the power-down override and the LFPS RX filter via registers
the combo driver never touches.

Because of that, the driver keeps its own ops wrapping the shared init
sequence.

-- 
Best regards,
Iker Pedrosa
