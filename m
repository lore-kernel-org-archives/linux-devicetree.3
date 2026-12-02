Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244580;
	b=SJYIZ19vlSf76XEMh+QvzRUTfZDlajmHXgt+SJy6I+3x+I4AAayMhXCr+dob26Gx+WGb
	 vgMRVeTfMcDA+n2Y/JpKEOZKLxMz3rI8My8WzkmTeY+SNt4HH20Ehb4/qb79zBlIRu5vT
	 L5Xiosuf2xKXlTD/Sap8frrDGi8zg+ntpFEayuEdG/VZFGSFBBIsKkg3nW//gtYEI8mh5
	 jjx5JnpdEh++qZKTzw/nje+YgDlzA88T7Jid4GnM1lugJ7NjY9BQxcgqBI+RYAqzZ9+b3
	 nlcEo5SGPjFlA1gKgo/Ni/c9ooeMqRP2Et4I2fMgvDGSK3FD8C16JYY91KeqNP5BIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244580;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CtmhpTUzbarZwibhrIE1vT+XTKQ7/ITfuXX9BiKA8GM=;
	b=zedYdk6G9x4atCaSENFvqTOhNuml3zPg2scjwyIuF+IzzS8SIm3eNBAQKw9GtuCFivsl
	 UCn7IX49vGJ6CIds7WzrhsoKqy9i6/2pO8dUajIN2wqoUDegf/bYn+TBcH8ZVnuHVzaUe
	 X8u8cVzUWsmcJYvmZHnPu+M/Z3KCgLHFz/Yt+EWfVCpZleAhtt4IH5s2SsQIU0iPnNgZV
	 naZqPzd/LCDTThqA01AbTxSbDAIaAvUg7jkrem3NQ1fPVy+r++gLFfmkLg1rh823qjqiJ
	 VJi2ThebrX1z0s+9Am8zuK1hYqLzJ96XTmIcvqdnnMUiRm4cGMVc8tXr9T6wLO1LgzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=NhFp1vsS;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fP6Ch0BW;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE6606A33C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 20:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DE6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=NhFp1vsS;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fP6Ch0BW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1796244578; bh=CtmhpTUzbarZwibhrIE1vT+XTKQ7/ITfuXX9BiKA8GM=;
 b=NhFp1vsSCndJ3lS64gh1zVzj/FYtnncbjcAtiiJfrB/TC9uDdnGUu2PSvnPQProLY9+QNG8n/
 ASBh++0m3zgxpTi91IlY90VcOVHG4//F1w+kmSI/1UD3tcqwePjrS9bZ2izcC3oZ41CpGycD3M+
 CJ6GZM193z5xTOrLbwRWMLNPtU267+9Nx/cLw9KWcBfW8b5X3ByGxavq/jHpfLFmwgkdyFLJl05
 hJP3NfhP3ypLH/QwidjCE18aZCFEsjXr+jb0jU4C4btxItzZoaNtnRRMxofzclHj57dNDUuaeZx
 fBHIng/L+Fzg8vVWgEbsG8lYjzQ28ER9dK+oOyIts3Zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796244578; bh=CtmhpTUzbarZwibhrIE1vT+XTKQ7/ITfuXX9BiKA8GM=;
 b=fP6Ch0BW5yq+W/TtiHMIUW2Jid/D6tYkJWFY4LhefEy/+X25nm0PFyZEggPjBJ2aXWSaKYN1C
 svOY9EssL8Wo+D5e1/qwcAMkNEfasMKMLKMrUovcUtrCKqzVIPxDb6VT1yBxFG7eb11LPpGb/8m
 f9fIxFGTwAL3zOTkIR+TxjA=
CFBL-Feedback-ID: 6b1084610a25820beff70b96:e8382a0727b3971d12b2a54744dae3f0
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1084610a25820beff70b96
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.46
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <d5162625-303a-437a-a270-76d015eac136@kwiboo.se>
Date: Wed, 2 Dec 2026 21:49:34 +0100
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
Subject: Re: [PATCH 2/3] nvmem: rockchip-otp: Add support for RK3506
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261128221713.47445-1-jonas@kwiboo.se>
 <20261128221713.47445-3-jonas@kwiboo.se>
 <cf1c4e1d-d9d8-4025-9d14-5e9684a92b94@kernel.org>
Content-Language: en-US
From: Jonas Karlman <jonas@kwiboo.se>
In-Reply-To: <cf1c4e1d-d9d8-4025-9d14-5e9684a92b94@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Srinivas,

On 12/1/2026 3:02 PM, Srinivas Kandagatla wrote:
> 
> 
> On 11/28/26 10:17 PM, Jonas Karlman wrote:
>> Add support for the OTP controller in RK3506. The OTPC is similar to the
>> OTP controller in RK3528, except that reading from the last 8 bytes,
>> offset 120-127, fails ECC on RK3506.
> 
> That means they are not compatible are they?

They use same clocks array and read function, from driver perspective
only the size differs, 120 bytes on RK3506 and 128 bytes on RK3528.

> But the binding patch says other wise.

I do not follow. The binding patch adds a unique compatible for RK3506
(rockchip,rk3506-otp) and RK3528 uses its own (rockchip,rk3528-otp).

However, the patch mention that they use similar clocks and resets so
the new compatible for rk3506 was added to bindings conditions that
already existed for the rk3528 variant.

> 
> Or is this a bug or errata?

Unsure, the datasheet for RK3506 mention 8K bits, with 7K bits for
secure world. On Rockchip SoCs this typically mean 1024 bits (128 bytes)
for non-secure and 7168 bits for secure. For some unknown reason reading
the last 64 bits of those 1024 bits trigger an ECC error status on
RK3506. Vendor kernel also seems to limit the size to 120 bytes to avoid
this ECC error status.

Regards,
Jonas

> 
> --srini
> 
> 
>>
>> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
>> ---
>>  drivers/nvmem/rockchip-otp.c | 12 ++++++++++++
>>  1 file changed, 12 insertions(+)
>>
>> diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
>> index 7eb834516ab4..3422017d391e 100644
>> --- a/drivers/nvmem/rockchip-otp.c
>> +++ b/drivers/nvmem/rockchip-otp.c
>> @@ -345,6 +345,14 @@ static const char * const rk3528_otp_clocks[] = {
>>  	"otp", "apb_pclk", "sbpi",
>>  };
>>  
>> +static const struct rockchip_data rk3506_data = {
>> +	.size = 0x78,
>> +	.word_size = sizeof(u16),
>> +	.clks = rk3528_otp_clocks,
>> +	.num_clks = ARRAY_SIZE(rk3528_otp_clocks),
>> +	.reg_read = rk3568_otp_read,
>> +};
>> +
>>  static const struct rockchip_data rk3528_data = {
>>  	.size = 0x80,
>>  	.word_size = sizeof(u16),
>> @@ -396,6 +404,10 @@ static const struct of_device_id rockchip_otp_match[] = {
>>  		.compatible = "rockchip,rk3308-otp",
>>  		.data = &px30_data,
>>  	},
>> +	{
>> +		.compatible = "rockchip,rk3506-otp",
>> +		.data = &rk3506_data,
>> +	},
>>  	{
>>  		.compatible = "rockchip,rk3528-otp",
>>  		.data = &rk3528_data,
> 

