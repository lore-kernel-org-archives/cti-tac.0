Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795796157;
	b=KqivmZmyeGhnFuRoq6g7TuW4xWZyFm7++J+TpObCcDHwDsJQpWszzLoIiY/Ej/YPJamg
	 tVvIwTAgfUrLuVmD0hMJPhp9A5XEEkZu+YaJ91ULcksbQPtvmMF0dunenH8ydjNSen8/G
	 0eKgOaVAUdhp2+6mRY7/th/1HsL5nec0ujNYUzUsSqKb+ySWf57LwxJHMw5EROYX2hvFW
	 2uGvK7OclTCddIyBY1pN4Npe9WfRveFUOD/QuhOoyp1xHhfJW2tK/NTCS/PlOtEGedXTX
	 /kgkc7RBrgvP1A8dQENBR42AQCi4oUobjn1puotFq7lsUSmcIixKK0lWxiVE4BS9mrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795796157;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:From:Autocrypt:Organization:Subject:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=8fWtIPKKwnyxrLOBi5fC0sTeZtMqEp1dJdAxeNG5uhU=;
	b=qJ9MkCf4rKmmdeg6E4bCbbK9NyV3Nn56MveDx7itxU1+ABjox/9N3pQl1c6XrBCq/EWF
	 Ziwf6pNDi9a0C5rn8bYOvMJ5t8cDHF0xGm/FrkiBlHqegzFYos8ur6jWBb9qlYnhxrTre
	 EexsnSSmGFdg4uJ1VIKxyxlfD33i77sjv3qjVbbJpY86B9whvQqFoJ9oPZygpt51VEGyd
	 ZzOMypr7VHGG/XwNcAITTvfS5+KqwJbno6bdZ6ZfsJxub1V8Fkwmy4ne3tI6l5Ox2Zihp
	 wIPTZ/ThBslcJUqbC9ahZhM1cLivsFPYNRS9eNMcaH3v0mBzi6cw2FOXszBwPClHuaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gPOfkzzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E48606A31E
	for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 16:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gPOfkzzV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31849812CB
	for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 16:15:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -1.073
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6FW9D3cvnSgY for <cti-tac@lists.linuxfoundation.org>;
 Fri, 27 Nov 2026 16:15:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BC5B812B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795796154;
	b=rDu7e02DSOzlibQXzsP8zP4Jn/NXyiWGb3+RVmQ2uZZPR9zOjEgQVzvBd5/X3YD7Le8s
	 Ey36Hn2g2w1WwpNDMyNV/jRgUcaJ6XhX+5btq15Xqnr8ho8QQHx+alH/6Ylr/na14zW69
	 HeDZVKOaxy9fFQ0+w6gnrp4DYnI7JkhLgjfjsBh0VqOzy5TVV0hj5U+BikKtIv0ELrili
	 fVHSsA6RhO2QR7WIe2mZHX1lcQI0e6BblNosn+DIknL9Pj1PlqQ+yPgevud/CoVu+/6VV
	 WHclhHKgDr4EucWLznv+6a+s3m0cnVc6X+0FyvplxJPpJ7YPCCxrV6aU8NnmTyyw77Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795796154;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:To:From:Autocrypt:Organization:Subject:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=8fWtIPKKwnyxrLOBi5fC0sTeZtMqEp1dJdAxeNG5uhU=;
	b=E7CSgLxktAKhZJ/gadkDJPE9yRQEnjjgWhJ4sMQ9UVibcaVxFPNBi5uY84pksXtjtxGI
	 F832h0fpt+N/+/N82P+qBfXCitReK30IqM/L/Dk/aTXpJ/WmN6sW+1bcDdfTPz+1o2E5T
	 Ler5oBf5ctOpGDWnjrSoMzjd2EYC6z0arhyQmXFenIcXr9hyJcjZkYoT8cWhzaWiUBbX2
	 AKgOsbRvBmkRhxefaMKwUEGRRSxljwAVu9KFogx/9QVwtfTCMGHRzFpLxSHqP/Qo/LLcn
	 9dWByMtQD0p9YRSX+R3wk6xEif5BbU3ilwK161yXlDuo2PTLhCbsQ27ZmnoXiYC5MzQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gPOfkzzV;
	arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=carlos@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gPOfkzzV
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by smtp1.osuosl.org (Postfix) with ESMTPS id 9BC5B812B4
	for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 16:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1795796153;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=8fWtIPKKwnyxrLOBi5fC0sTeZtMqEp1dJdAxeNG5uhU=;
	b=gPOfkzzVzdjwGOAAxAIDKTJYRoNa5kKeCd6yYH9fBgfwJl7uxpgEga76i2t5qeTcwi571K
	SRCVIgAbAAzZJBS91UrMDAxjCleP9kdY5tkpQSE4TvWsHM3mCOt5M+7fhL7Khhp5uNtzcC
	OyHdaK4qygsp/wdONRW7g8eQnUJGcsI=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-8-35hPgFmrNqq5WgH4HgDycw-1; Fri, 27 Nov 2026 16:15:49 +0000
X-MC-Unique: 35hPgFmrNqq5WgH4HgDycw-1
X-Mimecast-MFC-AGG-ID: 35hPgFmrNqq5WgH4HgDycw_1795796148
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so1583244485a.2
        for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 08:15:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795796148; x=1796400948;
        h=content-transfer-encoding:content-type:subject:organization
         :autocrypt:from:to:content-language:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fWtIPKKwnyxrLOBi5fC0sTeZtMqEp1dJdAxeNG5uhU=;
        b=FINmuOEiLTiv7F1dpF7Vpjk3KMPZ+hFfUfTpjp8usIINIzW1zBew0uo1/UixYgAjiN
         0W+EVF8pnkTb/CMbXuV03mwMTOpg1ThSCrrrdfJPcibjzrpNYY4mloGgk7yLsV74Xq1K
         GwB4QaBHu/vrRvHj4js+el6ZzBaSHp9ogsmUUVhKYNj1AZPxGOijB+kweK0TOftkzr6a
         e8BG+rVNlAXCgbDVglrM0DJbu2L5YraUW/bcsNx6g64tJE/JbQgC/bpEXA4nfz5CXGOA
         S/q8Zf8Ls+BxsjKrgBXNsDcOrZecg/ec/RQ9PI/EqyNeTp/AT/hbVwTCpR63ZaplHf60
         17EQ==
X-Gm-Message-State: APuU4Z81qxLUQeD+UkbsKlStViezdIqWRlNx4XE9enckXPg/QG6sphsh
	845GnNF9F+NWnV8Ht/w31g/aylSdJ8Rt9d4ds1TtZC15MxWe99Wd8S+dn+4Yf0rkNFGkxZoJN4n
	rMNqs4Aw9KbZrvWL95a5aR4mhy5/DhaakInRwQKGRmOHS4oHXk4TlORn338PZzULFIs9hqrMRYe
	ldgY81wTUl+HToTHsdpbFTF4Ts3UseBWNjuP5Zl1H923vJ40GWtX4umA==
X-Gm-Gg: AZFdTZclU7412WOCmRGQ30leQNphrAWLPFzxrzXWDBY6UATwZHo0niCtAkdIpJ2g7Cv
	Wpvz38dqWW9r1XRe9rsB0pNHRp/Or1kJ9e/beUftZ7PLGfswvDrZ4GbE/9m2JQybqDaQGrnuJFH
	WUfySrdR5qflUWY4Fj0xU86/Fjp1dC+ZM05ehJgsrVLImP8K6YwZATjMUq5eZy+JQl1Z0Xb/IPf
	ElUyQwMkeVA3n6nkArsDDQ9at71ZcipeWlE9MCDkHj5kWv6Er6ZX/DArn0xjcHj5j2tKYo17g0W
	VQRIXphGbizhtjLEcSAGa+Hby649x8faK5n6e/jo0Uymr0fJrNzJkaR5vYTL8dPwuUtLOYpL7+S
	SevJqQv3gFWQPD7ioFMOB2numvzvhCHFG39cz4k0rVWWv/j37jy3pBs+EPX9AT/whtq+jAYddV0
	XsIWQGU+ZQBL8KyiwUl5K9K8RNg9v/mnmKSsVHaMRM8EqFuhyN
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr4418395785a.14.1795796148359;
        Fri, 27 Nov 2026 08:15:48 -0800 (PST)
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr4418384385a.14.1795796147621;
        Fri, 27 Nov 2026 08:15:47 -0800 (PST)
Received: from [192.168.0.116] ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm1865688485a.41.2026.11.27.08.15.46
        for <cti-tac@lists.linuxfoundation.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 27 Nov 2026 08:15:46 -0800 (PST)
Message-ID: <fd075f50-b689-401c-8e8c-b583ecc5e706@redhat.com>
Date: Fri, 27 Nov 2026 11:15:46 -0500
X-Mailing-List: cti-tac@lists.linuxfoundation.org
List-Id: <cti-tac.lists.linuxfoundation.org>
List-Post: <mailto:cti-tac@lists.linuxfoundation.org>
List-Help: <mailto:cti-tac+help@lists.linuxfoundation.org>
List-Subscribe: <mailto:cti-tac+subscribe@lists.linuxfoundation.org>
List-Unsubscribe: <mailto:cti-tac+unsubscribe@lists.linuxfoundation.org>
List-Owner: <mailto:cti-tac+owner@lists.linuxfoundation.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: CTI TAC <cti-tac@lists.linuxfoundation.org>
From: Carlos O'Donell <carlos@redhat.com>
Autocrypt: addr=carlos@redhat.com; keydata=
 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
 hsfHTTi7JQ==
Organization: Red Hat, LLC.
Subject: CTI TAC Meeting Notes 2026-11-27
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SZjXY4jv2Pqjl62Jw9PX3bs2GfWOj4TWyt4S5K5WGt0_1795796148
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Attendees:
  * Carlos O'Donell
  * Joseph Myers
  * Siddhesh Poyarekar
  * David Edelsohn
  * Sudakshina Das
  
​Agenda:
  * Planning for a governing board meeting with Arm, NVIDIA, and Red Hat.
  * Currently 3 Premier members, whose TAC seats have been selected.
  * Carlos: ACTION to add Sudi to be able to make changes to repo.
  * Carlos: ACTION to email Jeff and Frank about their interest in continued participation on the TAC.
  * Carlos: What are our expectations of participation in the TAC?
  * Siddhesh: Attending meetings regularly and being part of the conversation.
  * Sudi: My questions are mostly about strategy for the year and our goals.
  * Carlos: Excited to note we've completed standing up a CTI read-only pull mirror via https://git.glibc.coretoolchain.dev/glibc
  * Siddhesh: The effect of breaking this down has allowed us to move each piece forward. We are boiling the frog.
  * Carlos: Note that glibc.gnu.org (which is website specific forwarding) forwards to the main glibc gnu website.
  * Carlos: ACTION: Ask for testing the mirror.

-- 
Cheers,
Carlos.


