Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911055;
	b=DYnrXwZ/eTzEDN2LwTj+F0PCzZBaW8Yg3dqMQPiu63h5TqcDqLW9bGbn+C9e6arq4rxH
	 X817zO2CCIFb+plrsEmFTh6gcNqpx9uQm2UXfuNnSMZnoPGSvTclH8OBNOm4bekflF+6R
	 P7gfP4kM6/4/DbSHzDPOKW3Io6UsyxUZDKMZ/F9w0hP8vhKnd6JtuUbjlqsaYjtn/i/US
	 dogdzhsFXlUd9S9wouOfCxe8x1iagy6bpK48vU6MiD+gbSUC7wY3RpcSbZc2YLfVjAZjB
	 93tRuTiXg13GENmucKP07tmiOWi76LVo9Tnf5JH7aXx9tWaXDqnwd1qrIVr6ybGQNtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911055;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=xbMKqJuO6r+ApHZDR6Eq/IIZ3/RPkIOjjn+FXrwjC+tKzYEFZfQXeYQ1UmRLfmo1Rc91
	 +X/BMGYQvKI5sn7Fm4aabT11AsWbQLej77PFo1DpnFkzNOFj/oOtCvaPqn8Qe8XpODWue
	 v3WR5aq4xcNo85JcicWNduLtdOl2cmAsTlovd0xHGpJlM8xVMP3yy68YDvIET3M8tttvN
	 JSqtyxSW3HIjxzF+T+fALhrPD5G+ivzXg4wrfEwI/ypWbmsPFfYxrZ1bd4+8SQm/84b9H
	 c35BMeT7jxqmuF0vsGQYIRnhGNcit5Pdvx78v7fKwDDSSAQ12tne4zzx2oXwM+1CM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iN61+eEE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EXiRqzHq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5AB606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5AB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iN61+eEE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EXiRqzHq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796911053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
	b=iN61+eEEM6z07Q/04FLu0lttMC7Uk5/mgKYNZ4zHMgcmfPDx1oareZonBvuKbUcLK5a+KY
	n3OnmIr96VqgdwISblZIzLX4IXW6Lo7gpyp9bzYdK6egvL9/I/N5DRVbamEAPVONqESmjN
	16hBRl/nSbWM6vcmBR4WVJ2DQS/usaA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-455-OBOqiasXNZG-esUzRA3Yig-1; Thu, 10 Dec 2026 13:57:31 +0000
X-MC-Unique: OBOqiasXNZG-esUzRA3Yig-1
X-Mimecast-MFC-AGG-ID: OBOqiasXNZG-esUzRA3Yig_1796911050
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso1197782f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796911050; x=1797515850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
        b=EXiRqzHqVnOuvyQlNOXT5km51JcWnbNtnkNdUz2cy+HbncuPbSKmqT6ZWjqnDJqg4X
         aiRPZWWCLWDCe0WMtXDVA/tKBKYD9M0/HcJan4+P1mD9FEGxFw1eXMmLNwCC1b6Z+crU
         fKcJZXqCYbgHwPa0g5Myi9xeitRE3oKf+wWYLWrRSGjF45Lwp1f7h/CBLOhhw2T73UGO
         vepOo8Reu5/9fjskw7erdJMpwFl/b0wF2AQA93Y98crJnGiOiuF2dsMaIsA6T/O9yL1I
         3usX9ZdeXu5LOQmm7fWmixyVTBbjHMD/fYDLerkcgeP9axFM4wlgY/whsUPB5MSabNBY
         ETTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911050; x=1797515850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9w4Ng00kyIUhTxLMIT1CZx4DTTy6SpT7ODFfNIkgaE=;
        b=Vegtj8kwL1RLPuJ/ARKb4y29NjeLwsjnfgxo1EurvaZvreCHfmgtdrFg1eUhvGidxH
         QDMXh1pKcRlXZB6DHO8ZNGW+qRgnfa9xyVBipE90h0TQEDcvTIChMMbqV7ZktboFUD4v
         YElFUgyKs1yfvKKbm3ipuzVqWsVCFUiPLNYhiRHEwTJUSFf07dS85HnDcZ5TfE0yBdh0
         ek7vBFxW5vtN8GTIH+05qsm94l0H+hg3d2xJH1QR9sU2UDxFUmmH4VXUvqmttaW+XIhF
         452kaozoVdRh6FhDAPIZhEpKuA983fbPEQG5jA7N2ZfwYyEjzT5pNSlb0q4j681BvNF9
         0r5Q==
X-Forwarded-Encrypted: i=1; AL+hErFuVem30rlvC80rdp6AOHScILP7XYZ+VkwbEq7NvoCNfiOSBXL9qIzuQizyg0uW99eznIW/MoYOtxQp@vger.kernel.org
X-Gm-Message-State: AB4q+uFch7cLyd7FknDVQhB22RSSOMpPxRehLwG+cHtojvdZ7GdDlk73
	YagW1CJs5rvP1x8d2JszaGEsf5FvWIMOFnOUk3v2avkB6l+WU8yz2D++hwDB2LCzZIukvQ33vkU
	hpoUMlmda0p6o6tgHigmzkhPqQAUxvJhD47W9Ip7J/QGt+vqUcfxcuhdsPn/SHHQ=
X-Gm-Gg: AZFdTZc+qZ/pkCUGMoo7fc7qnzz+W9wgMDQpZR8mMVVlcPwue/FIXI4JMdF+CyxbEgX
	IoNy8EQTOm7D70j7wQ0z7EB58xdPjg6pYvX6pNvRaH4fCwZ2fr9L1Xlkwl1gMMycJZ30WS6zGst
	KE9/lXPG5+BkJAlGdZ6sPdCtJN9bmRQ3NIsdNiLkeJheZPpU35c4BpEF2GxVK57Am5GsqIk1H7W
	x3J7Yu3QdA9XM1K+4DZHlbMP0bOS28X17+SNk5FytJf4L5aEOb9YTnKcZ40G3DKxQeq/14cN/zC
	aUEXhgmXuCe/hzI8/QxCqADfxP03yYNX2FIvsV0qa2yuDQGFy0n+7XzPq5vDomG3a/dHNww2cNf
	G4dSViiBe/73ziHjiJ/QZ8JLuDIDmWWDHgQTnd4IcE+O5S9Zraak6hZRZU+jE25gi8X/CmyFw8K
	LoxxgWHNGxT2q4bGDYBbYd8OzA3Kg0EG5C6UqMKItwupX8AT0hMK6sovA1ZwHG5o3fr/dCOQLv9
	mBJCXYLTCo1ugEmRMjVmHbbhVrUc9Wa8ex1BKBccdpvED1jd0oyFY0=
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199951f8f.54.1796911050222;
        Thu, 10 Dec 2026 05:57:30 -0800 (PST)
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr11199907f8f.54.1796911049786;
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm12917322f8f.48.2026.12.10.05.57.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:57:29 -0800 (PST)
Message-ID: <8bba5fc6-3f69-4a31-9cf5-b08ec9bdd35c@redhat.com>
Date: Thu, 10 Dec 2026 14:57:28 +0100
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
Subject: Re: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature
 trim cells
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-4-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-4-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/26 15:42, Jiayu Du wrote:
> Add the K3 eFuse controller and NVMEM cells for the temperature
> calibration data in bank 0 and bank 7.
Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
