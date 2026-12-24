Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136243;
	b=a/9fl6Fp/ykPC8UIKdx1uULQgSu68YteSMX99X7Iq9UzPDHA/D62Q8dYTGJiP1w/S3H7
	 28tdFB758830sCUi8kyOC0bDhzoKs3aOZIqpHUU07MIxsIWJB1Hmte1IRMHb5y5rrbWcy
	 kGvuBlf4MDNhaEK23TXAKhvVquiOLKlMEM4jXtrF3D0aAiqyci7fseCxN2hcgIzJES+pz
	 wCYa3obcXptDC5Yp2Fh9NecFnoeuUfKOmPj8jM/2CgmZOLzoOPP2DE4WIvpIznayLwscc
	 CejPGB9evByPRqJWhGLcv6IgbRYRfVi8UW5+GCfd/rL6+4J0u5/0UD4ZiJWZ/5JP6fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136243;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=afWQIKJJLbyf6e3TDwaUbdIlrh1lBhRgf/ondX3vgpE=;
	b=OMuKOATGuqffQc554LDdQYuaU0XMylRh0bCE4FE3UgAQCiajwMgWC3J53oLW2AxHgPOe
	 WlZzXHYZCnKEHVTX4Ed3noC1E91rvrxGqO0RpHqeoO4MxwmNemfJYozjvTkMADL+sKxKp
	 yh4vdi2ucd8VFIlNCPK+wNRBk34aSnBepILecp+Y8GUfGnkFH9zXVjSzJwfLlYS5dO5D+
	 PhMVNZ5u0wFihvjkbbyAJSJa9D/edUrHoJC1WZl+fkjSsJygUQ8Bc4N5w70cZSg2uoc+e
	 QhSJw+4bI3E/Eet45DJX64fOOnYX4HPUHjqU33w+bdxsU0SHGUrO9ozTBHKrD3QGOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dxdmail.cc;
	spf=pass smtp.mailfrom=dxdmail.cc;
	dkim=pass header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=YgaR1oUU;
	arc=none smtp.remote-ip=57.103.78.106
Received: from outbound.st.icloud.com (st-2002c-snip4-3.eps.apple.com [57.103.78.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340D7606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dxdmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=YgaR1oUU
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-0 (Postfix) with ESMTPS id E4D02180009A;
	Thu, 24 Dec 2026 18:17:19 +0000 (UTC)
X-ICL-RepId: 01a2a945-96d3-7a1c-b8b5-da3504145e8d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1; t=1798136242; x=1829672242; bh=afWQIKJJLbyf6e3TDwaUbdIlrh1lBhRgf/ondX3vgpE=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=YgaR1oUUQCi5Vy8wE+t7BDSnTMQxmsnR98tWehyqNxphOXZGoEmJZdV+rYO71oo2S+iqJjealUExHqy3q0Y9xkz28polNyIP3IqYZiSrvAYpCsDZaUHNj+uZK9l+gwXgI0SiQVlepnuHMx5dRhwLFQEHlaSPNRDcWI6ZxWkNh9VjmRLVHir+E2do9qfHxzpRYbAIs/pG3JxX4KFDZ7+vzTUe+8/FffbKYlIbL7AKvhHS7WY88K+JJ9O3Av0YI+K+LRGLcgJpQfe4F4EfgtDuGm7PASRCSx10VmF9qRUXfPnK9X3EcBmB6RDSIKg+xvHJPeweDITnuEGfi5REXWpwAw==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-0 (Postfix) with ESMTPSA id 5A4651800750;
	Thu, 24 Dec 2026 18:17:17 +0000 (UTC)
Message-ID: <32e1eeec-6e3f-47d7-996a-ffa3ee75f101@dxdmail.cc>
Date: Thu, 24 Dec 2026 19:17:16 +0100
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
Subject: Re: [PATCH v2 5/5] Input: s6sy761 - add support for ST FTS1BA90A
To: David Heidelberg <david@ixit.cz>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Paul Menzel <pmenzel@molgen.mpg.de>,
 Lukas Timmermann <foss@timmermann.space>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
 <20261224-b4-s6sy761-fts1ba90a-v2-5-f6aa24a08f4d@dxdmail.cc>
 <66162021-5aa7-4b6f-b111-af68784b4613@ixit.cz>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <66162021-5aa7-4b6f-b111-af68784b4613@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3MiBTYWx0ZWRfX+HRtkK3b3zm2
 JuxsgkBNGmlUpOyjBGvCTlOW31l7Dh3gdc80Ar3m82eUwIsguSa1atLNVOj8IqRNnQAXPbJ/w8K
 gJLdDRJb8qr0ZfFrd4i+mkcVZu0mi6Y=
X-Proofpoint-GUID: ukpb7a7O8h-7_CItRJ4C0JgsS6Omy8YC
X-Authority-Info-Out: v=2.4 cv=faU4WEQF c=1 sm=1 tr=0 ts=6b2d61b1
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=4Xuvw5ty44FKcjjuTMQI:22 a=Y6umjrVMwAiphxtmZrK-:22 a=MdtJ4ZVTEv0hdW_MyhAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ukpb7a7O8h-7_CItRJ4C0JgsS6Omy8YC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3MiBTYWx0ZWRfX+bldO6VCxuKK
 ZyCZ5NWjqqE2aWmTQqPc4cbfnSs8H0UmM8Ih4WDQaBs8dStT49EMFWzYCunE+24CzfUDeUYtOyH
 3zf+zN4eOa7sXFD1Yb6x6U4geAYenGMPu4J6mFoQrY1t7dK8jaI08qYwcDan1Q5DP47rB2kyIM8
 jamcnH5DCqGToNEnO38cCUfWmB8p3TgGh11wLGwC7XHenkJ1wfPtLJiiSJrojhHP7uRN74VMNk2
 8cdR/HDzqxPMz7HT9fk1QEwAoqhREe/KX60Q0jAF7dKltygvwOwziyrtVmc4bY4IYv0o39S9WfC
 HQM1UnBpOyMp902g4nHth00ApveBYYLKD76qYeHrV52ojsFP6yx18h0g9AXIRA=
X-JNJ: AAAAAAABe3YZk7yC3Tx1YrQ3BUyQxnI8J4WO77VLx1NFSBHO+tut5h7Y669230IezWvGBW
 FLh5GOR/ehsac1G7Cx4Bd6dIZPE0RDell8+OGncIF623z+ucKbcBzhkUWzCd/TfHU0PW8v
 6ZYMfbLconKbD9tLVVVVlFeV0eh76dUWqbIbQWDsRNvGzu6XFHF7l4bBQCGKkqyRDKooJ/
 Oa1Rkq8qnO6N30wyr4Es08RYQpKhW4s+ACas0mQaLGv5bSVYcnYbY6weuzupLEwMlUP/bP
 FEU1rk0pVhtFLP4msc25kEyOkNchxjcsjthZG35MQB4DDxKfcU6ds/7onC8YBxjwWLSB7m
 PIMxCBH3toEuhSBLjDl/PQgDS/0ul2BCMRbodyfBi6J8HSomMgIZX4TC4e0uAnfrECK4HO
 MuKmZ4Azi9MmxisJGwDJ38NKsoPYQCcwrFYCOK9r6bD2083L/ABh1hgvxQxtYr3HMmhCV7
 wzDr5AxC7W9E9hKZxyYck/S6+tbqtRrqPfnVNZjGWxRUrApI0v5/cxjoaJXLyA7/D1x5TD
 Q0EjQfSdltPquNdbexviOmXXPhfxl3ML9B7HHsmYiUW3sp7jytKJWV7vQmd8VfHGJYS/qO
 n6mtGh05CvLfo+1HUaeG1s79VW8wPr2NxCI+BuJzB28zijVJCEmKKMBAQkxFkvJTZiOMbV
 YLfzzvmqU35U1/low9I1d4hfC9l3AjHnuo8F5+yJaeYKD+NR4pN0v815aKOT8JBnMi/6fD
 GohG0XMqDmjSJ86/REz0jpUTqJtD8gCAkI3GTY8XG7F6PI2f7wKiuXMCoJx25eGsnF4kXt
 ZWTxMF1tPgj1rUTVXYZwbvCFd/74ImW33Xh5EtRyPdCB1F9ReMpFYTFJGZrEoNp1x5AKuU
 e7eGvfvHIVGb6deK8MgaHRop7yxvLJH240754+8gjrs3xISs60CrQ6/f39J3BfsXzTpOAh
 n5OCli+Sy7jrgIZmjlYtjn3POgJFhZc/ihf8hW5kvcxeTKgNKo+tApk7jhdgbJ61e+ZWVf
 /MShtL63ezaxONdX+CqaPU4YfmgCPpb/bYRF1OzZy29KTJwYbz6ZtBcb9eEtGQokxuBIGn
 Lvn7RQXIN9lJUtDrH+CM0JjjzJl1KVx7NEyBlO6Ot3i9brU9O3fnyhvULtxx3+AbLptbVW
 rQjUnLKzGi7u1MmS8ZvimLYh5xfiSofoR0v7Ru8a/3W/EUjyELqpMk9z4TEg/Y3vDkMqCQ
 zEKDWrWNGHHN0Wriq1ir0Qn5K5g/oFK19TocdfT8YxjKncxzx8t+L6r/yJPDEbjZzV3ulf
 ZQZ5aos8CdseV6g3WYhSrcaVgiMzJVkCxbwaibTIL2Hv4h5BvfkxfJ865n1w5JRbznrjve
 +fj1sp+FGVjO9f0yGuas0QX/UqlKwhUScY56

Hi David,

Sorry, I only replied to you before, so here it is again with the list.

> This part sounds like a bad idea even for the original s6sy761.
>
> stmfts5 had similar issue on some phones (more or less often). I think
> this is controller-wide thing, to wait until it gets back, which may take
> various times in different scenarios from 300 to 500 ms.

Thanks, you're right, 100 ms can be too short.

I kept it low because VDD stays on in the Tab S9. I saw no boot event after
a resume there, so every resume waits the full time.

For v3 I'd wait up to 500 ms for the chip to answer, and then up to 100 ms
for the boot event. Would that work for you?

Best regards,
Nizat
