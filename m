Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910846;
	b=yh9MwEAjxQomUQ50i70cW1yxdNHescAZn97CeFPB8RqkG+ddFl9117U5536FxzfaFrmY
	 mFPRstWvV/spVRjhQ19gxfiYyRUEC0BaWo1/C2UI/z5CH3iDyVlAPZ02ZtjeEwPP/h8Y0
	 DwYspj4nshjEZg0NaxE3VoY+y8NqLUr4Zq6V9r+zthLcNQROMgYWPGDOLQkocR8QLRb9+
	 IXCuc3JE2+/nd1guHTmspB84wPFaeBUQgTrz709XZOjgeMlcsQHo/fn8lOZgcu6Nvvy3t
	 f/pLEjkHVWQfruJUOJlFMnGy5yw2aoWcBYJqjnCxUWvIGq7nmzmhUPCopbE7XaujXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910846;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=fGTnpaB1nJb1SFw2BT9WOMvmliuU07zzvhJNh86e9bhATcGvmtbVDUUrmG7W1w0K8YO6
	 psGB+CE7h13DmzKoMUutuo7OgioWQDjiQ0rYyBqbrBbHry+fTHrBFbRxFeQe2U2rRDQ0L
	 6iMCO4tVQJCwKYs+GJYVRexdGkFGKrxxu6iibhV4mfbNo/VH/bdeoZ2snXrYfmCZZ+c3a
	 IOQbhVvL2d6TcHS9ClPX+L1ltEzquGJ2jdtWgTe13Tky9x1SQtyBYiYsLXBRHbcNP5gYE
	 gMj7UQJIeFu3JvJmQmxA7WyukQT1WhemrP9MjPSU1NNc7Ifp9tgJ85yhH83vyjt9z+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEqchR6s;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JMP9XWDa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4686B606A339
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4686B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEqchR6s;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JMP9XWDa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796910845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=JEqchR6s4LQQl1NX1s5OVtTB2tM5Y0pn9ysloQchXdN0iUmZDgFVAgsp0V/a8ueQ9teb+B
	lRQV8oZCI6iYV+iMhICBfss3BB/h5ZnQpk82/EyQc9/Tv9Zrj8IAkYP/NE+hm+2xtwxWoR
	TnUhcF0biS249z4xOwXf21jcsppZfcI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-76-vL3X5-P6OzOJqVM_gXXOlg-1; Thu, 10 Dec 2026 13:54:03 +0000
X-MC-Unique: vL3X5-P6OzOJqVM_gXXOlg-1
X-Mimecast-MFC-AGG-ID: vL3X5-P6OzOJqVM_gXXOlg_1796910842
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ddb61414d9so1470445f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796910842; x=1797515642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
        b=JMP9XWDauX93awOOTBi12wedFg9hPAydvQjCq+RLFgPYJQbwJeNGK/bGuCuqJyEapM
         OUiYhhzEvotFcZWSk17cyBHtAPvf2xziKNlogbDe0uUwhFopZ7yG9aHQSPQDIulhRb59
         J0gJzwk+kSuzwMeraHiqvFBkSto+2YHQC/UO722j9SIKMGXDjNZ3zfWL13P6Suj0Pym9
         zNyhmPTdDq6ROn9XFpswEH1befSrUNlw9I29KSt7rWUadGybJyQcYX2tua29/VXbMw4b
         J1km69H4+dKwJXtYabh8lbcdiUYePIeDkr1ZG8UwCY4vpHgPj4nNAGNa0NyPz/pG1Z4k
         j8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910842; x=1797515642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
        b=VSwS4JI4/Yeybpv5hIQdDB6MguNJwIJ8qak67H3lmLkASShSVT0Rpy/cQm6OYVUTF/
         mpOw8TRSc/gcMZPBZqukYC0RREMv6wpw3J/TUwl8a3oHqpgQ+nXOrCQJzN2GjTu+IMaa
         YoeaIwj9g2OfqzjrCO0TNKRM4kTIrcMU9h1Oi+9Ldx95RuDuvRcWOTH/o2zG6HPhn2pW
         wRjX+1+7zM/TwOdY+0XpmYMnWIY+pkFGok7wbs0moTfpk5T6iBrXVMQzGK5l34lGraN0
         DZIITxSBZw8SAX6nx0yxXJR/iNAQTFB74shn7MR2/GouFi9o+qsY+A7gToWwSS/dBpdO
         PQlg==
X-Forwarded-Encrypted: i=1; AL+hErEw2n9Ow1QDHHrJV9C5/JQe8ode75xrhp87kVsdog6OccXTsT/fT8PZI+XAXcgr0Stc7O3e+uipRA6U@vger.kernel.org
X-Gm-Message-State: AB4q+uEpprEHWk6c/Vg3NhC7wsCSQM7tIVovB1PLiaZbbofgk1cC0uSZ
	B2eO9glaO1vE6+/0pEENXjHg+gvwrtEOZhVDhI39JE3L6CrXpE0EHwBoldBMBWr7nt/ZiCTC0Xp
	fw3HUhWtH6/09UO/gmLMlyHEYZfJuBgbIgeh58l9b0UUSlDIp+ZcKYNLMkcFHgyY=
X-Gm-Gg: AZFdTZd2Mn5G3BIEF0MIJWhOtTEJut8vB4Rv3ZSDeBN7nbdFn0UxfGlQr8dRHEm4Iyt
	Lgcb3E5ab64x0sEQHpallWaM6PdVC4mDX82hRBHxg8zcQmKiZXBBIQVC+usfJDgS2ttOgrBO9KV
	EQv0gkd4FYxZWTSRcE9uKIcm9gtOXlcw08moh5g3P2BC0gyuo1MShV1jA6nC5i+pZknh60t0skD
	FN/7hsdpXIiWsnfoTD4cSrVsV1U/uB8A6bJ4X+XBAjnNmvuA1XCg9e7ihwAKTCUVwvvtXNyj9yP
	fl7gcCbnMS3FlSxxwk2D7oqIL7ta/3O4eKtGsoHEbO7iqAGV86cDl7Uc7qZkULL1qv4nQS1y1nF
	i1G/IMk2NNJJl8/FSwUwQ+QorzUkk/nYTR3/TWami01IIkQeEjfLTv2dzbYKHiJ3fY5pRA2iJkU
	WlQ1e/OwxI6JeafbaqYNSGJeRU9bueFXfV1Nvz7Ku54ZwucgHjtXRUTZiFlRzhJgIS0VzRIjQet
	5/+nAP7jdb2UQQ+daC2cvaqN+4T+90ONExTFs0uNdyDi116H3QbzbY=
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638214f8f.27.1796910841780;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638166f8f.27.1796910841308;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8121938f8f.15.2026.12.10.05.54.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:54:00 -0800 (PST)
Message-ID: <c4c8e7bc-e682-409d-a041-f2a491feb340@redhat.com>
Date: Thu, 10 Dec 2026 14:53:59 +0100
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
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-3-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/26 15:42, Jiayu Du wrote:
> Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> controller. These banks contain temperature calibration parameters and
> other configuration data.
> 
> Banks 1 and 2 contain the root key and SSK. Keep them outside the
> readable NVMEM ranges.

Tested on a SpacemiT K3 Pico-ITX.

The board is an early (likely preproduction) unit and both exposed banks
read back as all zeroes, including the temperature trim cells, consistent
with the uncalibrated early-silicon reports. The readout is identical after
an unbind/rebind cycle.

Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
