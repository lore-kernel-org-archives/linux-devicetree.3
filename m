Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440859;
	b=THuleY/6J2CKuo0zaiXboNSqatHLpetBYOghftWUHfelmgVasilvkW0kL32EqTtNchmw
	 gnCpmsIKgahWQC4FRxPAkDcwess3J2aLqNjIxHg/xAp4ROw2R4JveYLlrObLq6isupHQZ
	 4JfLEsDwsyerCIL41RqYLsLbS7KbV1J5m9BfxO43jg+YtjtpSVRmCWT1U3SRqTkOTWni5
	 ZG+5GhAm7BhsUEUmiBjF4VppDeT3vYi5uQYIWC5ZhQ2I/gwQz2p9F4i3EzTTrfDa2BZJw
	 i9/w09+WCQmWKe9VDrQ+N9HmqcxxxC+YE2rTIINj98drP5rL8l0ZRMIxcaTI8F8T01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
	b=bRysnug2BInk9kE7lloz/CJMg3Cn2GpKo9wmh8C6SDYJclEXtkqReJqf44ncNvN4uCmE
	 dHiUX2doTYN2NrSp2FJvwPjgZv7I3nQR4DYkuFjGYR4OmnwCoAmp4Lbs3p/KraYkvnEmK
	 CTMz0Ig8oZD+fhhbDx/UCEQNrz5H3VMDf3PJh6RERsenKPzkEYNWdu5L+HCGvuqUIKLN7
	 fu7T/QYahPq9VtXFgakKCs3wOPxbSvLE2KcDvgiXNSrhwfYQZ7dJ2Zl9KY09KjQmuHVEr
	 Cx6b+5w/9AHn+9AsRBMSJNTJBK7nIwlK7SgTspIZ5SWyHV54KZtwVwL3amCN3Pa7DIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOKIxuil;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873B4606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873B4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOKIxuil
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3395817eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440858; x=1798045658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=MOKIxuil7PHS3RKuYj65xXyUr8evcJc+DW9C0innqtgUIOoBWzDNS4wFJn74AGJlNF
         orrNgDtU+GI3BOFkzYIjQW2HuCHbFmBlQc/CqF1C2zR7MlCJvGiidu1er5E6OBfomBYY
         ATDJm9DgekZnVc/QgiqC1g1DElzCdu0fAqs1lH26IaQoVUlqEpKzSemUt7S2s3SLblkb
         /uEFmqZJ4vl9wvkG2fd2zS9YN8r8SZd7sgTNF2WYIwJmBoQ1NNPxKiE3jfWLCCr3dQZW
         XgdY8kXbrK26pWdQjQ6rbmSJqYt/MG+8O2XZkXOy4gtCxsdFXl8xvjwH/wloKCS3qzv+
         TYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440858; x=1798045658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=J/V2d9nDsaCstDw4cr0TCOiQnjSbvAvQ+lLFU0qcZ1f994gi8crMGqdyzkJfs6dtAA
         eLoqNev5ZJbDGT7llkV4nAXa3p/mjG0Lrxu9mSRW8Z527fNq99wSh9hQL0P2LSQFDnj/
         ZrhPWdHg7b+6c1nMf/9v/WcEys1UZA6VqaWwZxdYITSPzAPXqNNRhcwxnqHZfwZhRxN4
         CHf1DepTBeM1F0lasIUGXflJEspLxKLPUjHAyabSf32Eiq66PKx+PlXclE01GPoOwOzp
         IqR2FyzA7dvnumGTi4dRHsA7CQFSqYENbLlvZqACFlI6QlZj6iAabSCjQxORrszn5dk4
         14fw==
X-Forwarded-Encrypted: i=1; AL+hErHC3N7vNYfZXmsDAy+GKBDDQ+JeDrdECWGkxVg4jHBVDa7LYsZ1mTAwIr8+MEm1zEWi5/z+cvnadiL0@vger.kernel.org
X-Gm-Message-State: AB4q+uGuQsclIpKmGPTim7B8yuaahFU67o+TzJLhNFiTZlPE1YLA0l9F
	MovZ6PpDRlf+WCZOi1z9knlGt5me/RtkeWxKhduthqMVa2YA3g5quVnU
X-Gm-Gg: AZFdTZdu7W37N1mo6h75h5gZIJamsPxLlWfifXeMLgG7aOiaZO5lXEl8q74fE3R4zcI
	4uMNR4rk+mtcHG/+mC/mv6zYVKj/H7DHCabu+rRPpP3L28DxOGsN9J6JYfcHoDFWRkcoPpIMEvd
	aICDNM+rla6Zxgb9MY181uniJ1ootbtV2SWNIB8EV2N4iQrtIZg7j0Te1w0sdQkgCNhxBoABCKF
	45oe9Kyvc7f+6VlePqZDbHQjhQEo/sBVcQjGWoE7Gp0WAyr/1s1TeSQq5TBSe3wIhw7CvaKc7MJ
	KmxNoe8sXlIZ6lhUJumaJUE7lfMuuNosnFKWIqPJpDGL8BMCR13zNzcsZP8SIQqOSjEAaDt/rsK
	N1Nj2JJ1OJuUatXoNfDZEoDYIrx+/2xbdZ+VUrpOU+jHcznET1OUJGV5YW6Wa7gyfL5zK/Frte/
	XKtiAUPiL5NJ3s6xrmqqVsEcUlYWUm5RYASesZf2zlzOv1AxLsSEko6Jg9lt5FZQ0SHlH5GmEg9
	1LbOb4hq9ZPdhlVkN0BDO79ktAwGGNP5xXGZPqnHP2Qmj2ipIcWAywNCHtFpJg4QiGWUTQt3b9X
	rQpOY0AZuhJfpgocdes/yk+ew7Q4S4W5jkRtN5xkm4ZEpWQ=
X-Received: by 2002:a05:7300:4350:b0:387:465a:8e77 with SMTP id 5a478bee46e88-38a542d72b3mr4312811eec.16.1797440858389;
        Wed, 16 Dec 2026 09:07:38 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14235554eec.10.2026.12.16.09.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:07:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:07:19 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Message-ID: <47hrezcwfcucnqbpn5vkvqmqt4tuyqodrpiiwyxjmelv7qrmje@bmzw6uq3fr44>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
 <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:59:09PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +		thermal: thermal@d4018000 {
> > +			compatible = "spacemit,k3-tsensor";
> > +			reg = <0x0 0xd4018000 0x0 0x100>;
> > +			interrupt-parent = <&saplic>;
> > +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> > +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> > +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> > +			clock-names = "core", "bus";
> 
> Cosmetic: the binding lists "interrupts" after the clocks, whereas the
> dtsi places it before them. Aligning the property order would make
> review easier.

Thanks for spotting this. I've moved "interrupts" before "clocks"
in the binding, including the required list and the example, to
match k3.dtsi.

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
