Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136884;
	b=uQjx0I/ecVTJH/gPg69Q252nHXK8H74cd83fUIG8WMa1lRMiv2PAE4Q0v0E6kf/eMnHi
	 Cy15bI8t58V/YJgZA6o3VBclRH06j3Pwc3WHA2mn6rPc6TigmBG2QwW2RkqactQu/peBy
	 W/N6c0eBBJY7eiW2ERyHjl1BQklokrqfWKoo1XrERPDw3GPMDUf1vZlzomyekXA7ScJa4
	 /5298zOvqsNOIP10376dpNz/OZw7PJg1zZviG0+FNIE2vmWH+4EWZL2jvQBtL5q4L3lxB
	 1IF0UA1qP4KhljNeYupyDTndrxiA49tK9g9CLcp0h5OrAhbJcNs4KEAmvUpEDr4o9jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136884;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=rVIgLC0nhtO4B1I1jYdfBbeMAfMfFV/+ZPst1nInKXk=;
	b=4cKLNT8VcYrudNKbWU21KQBYxOcRfIvfh1b4gqxuAnHyZLbrRkJKvNyRQXHoORuywUi6
	 r9vvsblJUCyVQNXyZ3RqvdSBoRW5uq6bQ5sijuhBjXFU3WnYdFqz7i8MoFzLZECRVqkKr
	 oWQ6RAxylizBnwhKBwVsM3cI0vWi7KODAaIA9nsWoehvj6mN7N/65AUAyIDa9Y89h4iwv
	 Qr+ytR0UPeUEYTukrd4S7Xw3jiSMCOi7cWXYTJpAbjC6BC7ETISgU6F7ibc2EDH/7AbD2
	 o2GBuhG8dMiPcdp0W6SLy0NU6PPvweUd35L88Rz3Vn77VApLH1f9pLd7KuIP8hM0t/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=ULZQbaVB;
	arc=none smtp.remote-ip=57.103.79.61
Received: from outbound.st.icloud.com (st-2005d-snip4-8.eps.apple.com [57.103.79.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3357606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 18:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3357606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=ULZQbaVB
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-8 (Postfix) with ESMTPS id 75E2C18001F7;
	Thu, 24 Dec 2026 18:28:01 +0000 (UTC)
X-ICL-RepId: 01a2a94f-6124-772e-b52e-ae87c56cbc54
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798136882; x=1829672882; bh=rVIgLC0nhtO4B1I1jYdfBbeMAfMfFV/+ZPst1nInKXk=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=ULZQbaVBQ73WlJsQnjo63IadJzGV/kObW36jAa1MhJnFG4lbpgwhW1t1T49LzZhILPRAmg42v/4+IBo8zXqPEmM8JZjK3GVSK4iYFI8S0GGIpodZdM8jzTcVQoCX+jwot3eDexsxvvTUtAbRXwIf16go7FmxMUVA87q+LruKB6zrs5NTxGplDaIXnmbJ/r/HT+waxyrBS91GQuNMIL2S7mWy6J0O6Ew9SN+YLGXZGIpktMe6gNEkIVHXjpEPRxMrhFVQf0B12lzJXfx9DyQN8BwJzH/JalK8lPrFHlZKHAybnj+ck1bgxxg29377nqMZcgqB/Vng/xB3jR6h5+u6jA==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-8 (Postfix) with ESMTPSA id DF2F21800189;
	Thu, 24 Dec 2026 18:27:59 +0000 (UTC)
Message-ID: <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
Date: Thu, 24 Dec 2026 19:27:58 +0100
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
Subject: Re: [PATCH 0/2] power: supply: Add Silicon Mitus SM5714 fuel gauge
To: Asdlerto Korry <korryasdlerto@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261108-b4-sm5714-fuel-gauge-v1-0-c659b6c0884a@dxdmail.cc>
 <20261114194800.503418-1-korryasdlerto@gmail.com>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <20261114194800.503418-1-korryasdlerto@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3MyBTYWx0ZWRfX+ZXYigO5molT
 D5xYWqC+HhGPUd7sHTPel4mLY8AMShtug1nmP6gYYfHzWytdldA5QCT9zMADuh298abZ0SvFnEn
 ovqttb4bLR8T4+USdcfIv0QXSnzR5uf/IjUC268PbnDhRrOgyyi4nKQcf1eaIbQQU6rZzRVzj/v
 MhVC+HN65nO32ZJ8ekqfTdSKGgPZ2GZaFosMvCozHnqXzLnI8VKUwb1tCJX7y2ekJoFiTJO3W6Z
 b21aamMT8wysQQ0/tRln+qdxNk+dIGMprnrYZExc/888UpdFy3Qfv/xyKluuAv6WX6mftBoTsq7
 tLDs8Kr0J9UsQBRwR+Gjh1LCwnQVif6d9yyzfgvDvSzPl6arkuX09zgGN9ZNho=
X-Proofpoint-GUID: CM2TFVcnwSdFCYqy7g2U2wVA8sbuaKHM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3MyBTYWx0ZWRfX/6bFtDcVu71i
 I3K9kz89QqZ/lrA772RQW5cUMvAopHc9UlglsBX6SDRfuDF8MFNGuSG6a5pd8wWYFT79kb+3h4M
 HYiqV9dt1Cne2JR/ULFPH31hN+0BasU=
X-Authority-Info-Out: v=2.4 cv=LIDz05W9 c=1 sm=1 tr=0 ts=6b2d6431
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=FseGFa0Ubrda8wqeEFuV:22 a=BcP2M7hESJe1IMZp_foK:22 a=UX8lIbd76sIwmhvrRi8A:9
 a=QEXdDO2ut3YA:10 a=QYH75iMubAgA:10
X-Proofpoint-ORIG-GUID: CM2TFVcnwSdFCYqy7g2U2wVA8sbuaKHM
X-JNJ: AAAAAAABL0Dus3AzgJACmRVCEvRnCkZW9OyimwHOZWfsOwnxWdgmH/SmzMDNzyjq0R6LFA
 3SbsmxtoCIwR18XoO8wnBAFiR1xL2eUYZTh82nzBadi5JRxsDgNhlDe8TrQJk0+3FAp1gS
 geien01ojUyWG3zkD14xeqatUxONbGLiCuJfrWSZbYrhzMQrB5V0kWCdrdgb/sJeFh/8rn
 6smvch+PcB2T8IHy+WApd7DkZJZovHSTe7NhgA8fmFbw8/aecrOxI1jihZyQE7QJjcADRc
 oudAaruWyM2VJfhzQPfk2MM2Ru1+o9Atb8kpms52LLECJl+g2B7mPdrIhB79TVwpabIizc
 b06hSXIvYBYvpcgnwGHq/90clPIKnCcGltkaeS8M6Ngyi/FE72TDWLwuUfPAebSQqDRgGX
 izhgyiRyv4nS9KQ6rCrg4QYnlastGojWHhWKGeouVN9tD9Y1fdacZRUkHIY3Hr360dGdmn
 dCvN6txESBblMQYw8Neg2yc9r/W/G4/A1lIne9/2E6MirqjOraU7EjTUakQXoromQBuRNn
 /tvKbvhhFLqRVWHVmTy4/UaIH2Y83AL+/YpJcVq0qvmqXE1lraD9jDWJ5WuG0fVeXeejA3
 DmkRZfHztrj7iC+7H/XCWcvNJvcJJqm53IQCt2ZbdmySNSVKuCJIMSADRBKzV5IvF6tB0c
 3mRiOxJCdhxrfiGez+YdekrGzNZQXuuI6VtCBEpXMp4nLV3taVF+G2GnXT6nWRjbE+4YI3
 PIt4mwXmjzHna+Y8PIsqzrHzDuPBeIgUwIrJKE+YwujulT+cnPL0b07IRur7t8DWjz6pI0
 Tbu1pLOQ/5Ud7LvD6L+IXr9R/zlfdZQcOskjSeLoaLpe9TFromBg/5RaBjWUCz5BT8/yF2
 I5aOPVx0GJo57yyx17audGTXOQc0iFeJePreCurzJqHVTrbI1WwjumdD0D55QZqi5phTlB
 Mb7rtZw66COdJaebnSyvKDyax95hMwxxgmFkt5W362mrjW4lj/WD8yx5EA3AuNxLMTvWyA
 uPXXLplafbnmWQHaMyNZQyNHGn0LgoU+l9RDdFQ8BbizBbPnEEeUOHGnHpzoCXogf2zbLy
 QPzu59Yd6icX5XdtVxx5Tc82VQEzmFpel17/VRZCu/a8gVfKv4cTTF9XWoOrjtyEEy/awo
 6Rb4hGha0spU6t4VCyqhgp0p7HREQdE0Asvj+gocbIH175VM5ajlurz6DXWACa/fpn+wGR
 d03IwV/JMukgIlDmuQr9oxOwdq5O5KSITO9Gz2ez9PRBVGU=

Hi Asdlerto,

> If you're interested, I could send a follow-up on top of your series
> that adds TEMP through io-channels, and VOLTAGE_OCV from the gauge,
> once this is merged.

Thanks for testing, and sorry for the late reply. Yes, please send it. The
driver is in Linus's tree now. The Tab S9 has its battery thermistor on an
ADC channel too, so I can test it.

Have you started on the charger and Type-C parts? I can test those as well.

Best regards,
Nizat
