Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184756;
	b=0lopRhfsDL/AjgZOvcBdxROj/BVB9RSqQxcOgqxAHo6q8hRlgbtgUs3BssvPqTbYNPG1
	 swMG0FZCu3DUNv8u6vpINSq0KWc1Yq649vszoEAORluLqCkukBqkH6unHYipc/v4C5x1D
	 H91zCpC49JPA8Lz7ab6NSFAlYa44dh5zDmyCapjTvMZPocwIwLmTDj/hjIr/CuI3hblPz
	 1jw83jmOr5Z8PYfVg5iStDwPIxqTFjx/MX+3L5QE9v5amrJJR9jF1YrUje+q+uY5RKRGw
	 H7uzAEPvpwFNpbTzsG84eYWrnGS3E+5ySJO9QR1ob1s4FqFqOZnHkSLki/l6Pun495Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=ObZsMV9bM5voCtbu2R8f87Qhrry7GfH4oRi22/HBkbegChGMJ5vjwIMoUEn1DJzcKmRf
	 U1ryHKsCsomnHIZYYQ1yC8GDWFIeH/wRKvUlGBCm5L6c1RjsSrTfDVn1g3W1KDFLAxgDj
	 Vn5UJ1KoyK9DYidCCgxKml9Uep0rRVA6XnezKPPTnwoc3nRkWMEv9bhd6gmYlXPpchyHZ
	 izE66YzRKyU3yfmJsrif1vIv7gAzyzTp/E5hFyqJHlQURZnRG1+9lSGdOWnY0aCjTfggK
	 +LTtfJQV0u3lmK/y+mUhfuCKfcmIDKgXJkOI/xUNg8ZZ845CNTTo+bA4BkRFAuPN71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sRxVRCCp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E2F606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E2F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfU4hiA5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sRxVRCCp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
	b=IfU4hiA5MEwk4ZDlUTS738bGrbJt0p5OxdMDLw9l4/sLzJT5g4tn45aT9C41ann7P7pcVi
	+yxOtdq9nr8788g3y5YaG04JADMfz6eFqYPAHhJQPROU22aoIWntbP94iSrJSKGdvRgFC8
	VTj673oYMeZQe3tBEHJh/gABJ9x0dRQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-353-oMfTUQILNnKGU67b3bLPAQ-1; Sun, 13 Dec 2026 17:59:13 +0000
X-MC-Unique: oMfTUQILNnKGU67b3bLPAQ-1
X-Mimecast-MFC-AGG-ID: oMfTUQILNnKGU67b3bLPAQ_1797184752
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1318625f8f.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184752; x=1797789552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=sRxVRCCpyI+a+WKTIuYi8wpYBCqbHNxixbu84JvOAFriV0JgQITG1zgHFg3h5/VHKX
         TgNHsNn5ZwO8xRahV1I6SQcCYT8VRHYhy7eeiUFUVQD+LPvTehykkun1qp317zDEhUpW
         BLskWebQMtYuAOXgdpdTVVqm4irw3/eD92VA09tGHq1Z5GiH4oTYmjGKeJf3Ua+oBX1u
         7lg1Q39aBPxQFuddXVH5uSqEe98iGoOM0enzkb2e7b6nCOjxfHVuXI5FuRcP/Ax4OXz1
         FdNpeFrOmCsJ4z2Uqa/bsEpXKDMZ23bsjg/IFaoI5D9yD1k9h0g2O7sd8rL0C3a99qy5
         ww8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184752; x=1797789552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11Hb/NyL4rcdX/VPfG50QwM8BlyNrjHaUHmO/Ft7mPg=;
        b=lV00ObebeOOotpuOi6T/7Zs1Wjhje9R6tqibbuAz1FOmRsY2+Sbmm0tYeueWloZxMV
         tSm5kGKifokr0fw0aLebdkBhTZZwjBQ9rQT/WmXP9yS6oPrg4naeVsG0lockdj5oNXL3
         OFSZiaNjRKtNZISSwTuxE4viRc3ExlzDddgX24gMjw5BCPgzzmYYPSFXI22ZaFQaSlIF
         6JIaX1KMjr6xd2KfSYVefEs5DDr8jmEDCcpd/dvLrw7FgIWv0O1gJxdf8vyNDSbTkE3I
         uGPrka3rv7h1AppQXv3jiP2WwWwhwkAKvLf0bztvPhAc668j77WzVok79QZBD701vaZX
         jnjw==
X-Forwarded-Encrypted: i=1; AL+hErGU7PO8Oohr4bvSJ6jNjirmDaknHiVyuWh3ylE3x3pX1ZhngeUByHsQsLhA60Zc4NTuv1JrAD1fU9dp@vger.kernel.org
X-Gm-Message-State: AB4q+uHbLiUWpdVxmjh4FhkKrjDTLvDGqSRUg+7B6653yZsr5dFprQ9p
	msY4aP3Z8gMjvyMZRElNdFNm8+vqNm7bdk5BxRG3E2sVIUn2MDI6d1SjJ/2g4dQ2GbUktz0NuAj
	+tWLmuMSU/d6UNw4yi9YECKCi6tQ4JoHos+nCUXFbdiPer1tEU9j0YjKvxTXki74=
X-Gm-Gg: AZFdTZe+0L8ZWNClzm2UvwMAqTPSzE0pd+PTCsRV44xrVyzLBM+S5Bwk8u/ShYb6EqS
	dtf2cAxbega0D0ySrpmlH7poMy8e7FM+06H66XXR0uOyObwTDKECEmryKUZKTeCrDlMY7Tu9SYx
	lSZxjlnY7L5L99eqOAGQM8tjz42DH2PXkASnSafKeRk2cBzyMMGRC/sE5VLoYhCncEptcNB6ugm
	YD7lYwEQhPEgLSdhJNVRDTYLtY7Wtp51G8lxOZUiov8C3bug0RTWqYsbJeag0STszk/IVzchdNb
	nqhIyZdfl5uwAyHS2Txcmub3AgouGTcB6fTDHMd3q0URfMaSKEkiOP3/ngMbddhH8ZAkSKz1Jnp
	92O1Ycy8+fe5s6mltNpMvqGBgm0uJSphRovGAgWy1hmX4EBOVP6IgbVSXHXOc6QSNImbdCZiwfn
	JP8ZQQytXTgVE0iIk8FjQOdS9q+yjPY9H9Sd2TbEBWRgIOsMdOzesQPv+UN2XDY4C3Vd9Zevm/x
	gpnoV35e22xBA7YUdWlMGczw5+TwHeOJUNJ2IIZOwsdoWv9UQgDeKTi
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274868f8f.37.1797184752251;
        Sun, 13 Dec 2026 09:59:12 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr6274841f8f.37.1797184751888;
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm3916838f8f.7.2026.12.13.09.59.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:59:11 -0800 (PST)
Message-ID: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
Date: Sun, 13 Dec 2026 18:59:09 +0100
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
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-4-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +		thermal: thermal@d4018000 {
> +			compatible = "spacemit,k3-tsensor";
> +			reg = <0x0 0xd4018000 0x0 0x100>;
> +			interrupt-parent = <&saplic>;
> +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +			clock-names = "core", "bus";

Cosmetic: the binding lists "interrupts" after the clocks, whereas the
dtsi places it before them. Aligning the property order would make
review easier.

-- 
Best regards,
Iker Pedrosa
